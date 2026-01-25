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

    let root = stdout
        .lines()
        .find(|l| l.contains("VERILATOR_ROOT"))
        .and_then(|l| l.split_whitespace().last())
        .expect("Could not find VERILATOR_ROOT");

    let verilator_include = PathBuf::from(root).join("include");

    let status = Command::new("verilator")
        .args([
            "-cc",
            "../hdl/sim_top.v",
            "../hdl/top.v",
            "../hdl/memory.v",
            "../hdl/regfile.v",
            "../hdl/alu.v",
            "-Mdir",
            out_dir.to_str().unwrap(),
        ])
        .status()
        .expect("failed to run verilator");

    assert!(status.success());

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
        .file("cpp/wrapper.cpp")
        .files(verilated_files)
        .files(&[
            verilator_include.join("verilated.cpp").to_str().unwrap(),
            verilator_include
                .join("verilated_threads.cpp")
                .to_str()
                .unwrap(),
        ])
        .include(&out_dir)
        .include(verilator_include)
        .flag("-std=c++17")
        .flag("-O3")
        .compile("verilated_top");
}
