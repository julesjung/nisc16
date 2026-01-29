use std::{env, path::PathBuf, process::Command};

fn main() {
    let out_dir = PathBuf::from(env::var("OUT_DIR").unwrap());

    println!("cargo:rerun-if-changed=../hdl");
    println!("cargo:rerun-if-changed=cpp/wrapper.cpp");

    let verilator_root = Command::new("verilator")
        .arg("-V")
        .output()
        .expect("Failed to run verilator");

    let stdout = String::from_utf8(verilator_root.stdout).unwrap();

    let status = Command::new("verilator")
        .args([
            "-cc",
            "../hdl/top.v",
            "../hdl/memory.v",
            "../hdl/regfile.v",
            "../hdl/alu.v",
            "../hdl/instruction_decoder.v",
            "-Mdir",
            out_dir.to_str().unwrap(),
            "--public-flat-rw",
        ])
        .status()
        .expect("failed to run verilator");

    assert!(status.success());

    let verilator_root = PathBuf::from(
        stdout
            .lines()
            .find(|l| l.contains("VERILATOR_ROOT"))
            .and_then(|l| l.split_whitespace().last())
            .expect("Could not find VERILATOR_ROOT"),
    );

    let verilator_include = verilator_root.join("include");

    let verilated_files: Vec<_> = std::fs::read_dir(&out_dir)
        .unwrap()
        .filter_map(|file| {
            let path = file.unwrap().path();
            if path.extension()? == "cpp" {
                Some(path)
            } else {
                None
            }
        })
        .collect();

    cc::Build::new()
        .cpp(true)
        .files(verilated_files)
        .file(verilator_include.join("verilated.cpp"))
        .file(verilator_include.join("verilated_threads.cpp"))
        .include(&out_dir)
        .include(&verilator_include)
        .include(verilator_include.join("vltstd"))
        .warnings(false)
        .compile("verilated");

    cc::Build::new()
        .cpp(true)
        .warnings(true)
        .file("cpp/wrapper.cpp")
        .flag("-isystem")
        .flag(&out_dir)
        .flag("-isystem")
        .flag(&verilator_include)
        .flag("-isystem")
        .flag(verilator_include.join("vltstd"))
        .compile("wrapper");
}
