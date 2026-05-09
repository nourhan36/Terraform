resource "aws_instance" "bastion" {
  ami                         = data.aws_ami.amazon_linux_2023.id
  instance_type               = var.instance_type
  subnet_id                   = module.network.public_subnet_ids[0]
  vpc_security_group_ids      = [aws_security_group.bastion.id]
  associate_public_ip_address = true
  key_name                    = var.key_name

  tags = merge(local.tags, {
    Name = "${local.name}-bastion"
  })

  provisioner "local-exec" {
    command = "echo Bastion public IP for ${local.env}: ${self.public_ip}"
  }
}