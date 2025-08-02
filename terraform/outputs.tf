output "public_ip" {
  value = join(",", linode_instance.matrix_server.ipv4)
}

output "server_id" {
  value = linode_instance.matrix_server.id
}
