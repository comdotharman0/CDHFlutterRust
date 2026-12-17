#[no_mangle]
pub extern "C" fn cdh_core_add(left: i32, right: i32) -> i32 {
    cdh_core::add(left, right)
}
