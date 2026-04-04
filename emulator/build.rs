use std::{env, process::Command};

fn main() {
    println!("cargo:rerun-if-changed=../hdl");
    println!("cargo:rerun-if-changed=cpp/wrapper.cpp");

    let out_dir = env::var("OUT_DIR").unwrap();

    let status = Command::new("verilator")
        .args([
            "-cc",
            "../hdl/top.v",
            "../hdl/memory.v",
            "../hdl/regfile.v",
            "../hdl/alu.v",
            "../hdl/instruction_decoder.v",
            "-Mdir",
            &out_dir,
            "--public-flat-rw",
            "--build",
            "--quiet",
        ])
        .status()
        .expect("failed to run verilator");

    assert!(status.success());

    let output = Command::new("verilator")
        .arg("-V")
        .output()
        .expect("Failed to run verilator");

    let stdout = String::from_utf8(output.stdout).unwrap();

    let verilator_root = stdout
        .lines()
        .find(|l| l.contains("VERILATOR_ROOT"))
        .and_then(|l| l.split_whitespace().last())
        .expect("Could not find VERILATOR_ROOT");

    cc::Build::new()
        .cpp(true)
        .file("cpp/wrapper.cpp")
        .include(&out_dir)
        .flag(format!("-isystem{}/include", verilator_root))
        .flag(format!("-isystem{}/include/vltstd", verilator_root))
        .compile("wrapper");

    println!("cargo:rustc-link-search=native={}", &out_dir);

    println!("cargo:rustc-link-lib=static=verilated");
    println!("cargo:rustc-link-lib=static=Vtop");
    println!("cargo:rustc-link-lib=static=wrapper");

    println!("cargo:rustc-link-lib=dylib=stdc++");
}
