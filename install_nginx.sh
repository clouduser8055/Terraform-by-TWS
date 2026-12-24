#!/bin/bash

sudo apt-get update -y
sudo apt-get install nginx -y
sudo systemctl start nginx
sudo systemctl enable nginx

echo "<h1> Terraform in One Shot by TWS </h1>" | sudo tee -a /var/www/html/index.html

# sudo sed -i 's|</body>|  <h2>Terraform in One Shot by TWS</h2>\n</body>|' /var/www/html/index.html
