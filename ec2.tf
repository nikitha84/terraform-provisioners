resource "aws_instance" "web" {
    ami = "ami-0b4f379183e5706b9"
    instance_type = "t2.micro"
    vpc_security_group_ids = [aws_security_group.web_sg.id]
    tags = {
        Name ="provisioneers"
    }

    provisioner "local-exec" {
    command = "echo server IP address is  ${self.private_ip} > inventory" #self =aws_instance.web
  }
  connection {
    type     = "ssh"
    user     = "centos"
    password = "DevOps321"
    host     = self.public_ip
    }
    provisioner "remote-exec" {
    inline = [
      "echo 'this from remote exec' > /tmp/remte.txt",
      "sudo yum install nginx -y",
      "sudo systemctl start nginx",
      
    ]
  }
}
resource "aws_security_group" "web_sg" {
    name = "web_sg"
    description = "allow_all"
    #vpc_id      = aws_vpc.main.id [if don'tgive ,vpc create sg in default vpc]
    ingress {
        description = "Allow all ports"
        from_port   = 22
        to_port     = 22
        protocol    = "tcp" # allow all ports
        cidr_blocks = ["0.0.0.0/0"]   # allow from anywhere
   }
   ingress {
        description = "Allow all ports"
        from_port   = 80
        to_port     = 80
        protocol    = "tcp" # allow all ports
        cidr_blocks = ["0.0.0.0/0"]   # allow from anywhere
   }
  
    egress {
        description = "Allow all ports"
        from_port   = 0
        to_port     = 0
        protocol    = "-1"            # -1 means all protocols
        cidr_blocks = ["0.0.0.0/0"]
    }
    tags ={
        Name = "web_sg"
    }
}
