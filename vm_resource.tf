/*
* Random VM resource
*/
resource "random_id" "vm_id" {
  byte_length = 4
}

resource "virtual_machine" "main" {
  name = "vm-${random_id.vm_id.hex}"
  cpu  = 2
  ram  = 4096
}