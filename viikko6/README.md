Week 6 assignment - Docker, SearXNG and Nginx

Task A

Task forces you to install Docker to your Ubuntu server and i did it with these commands:

sudo apt update
sudo apt install docker.io -y
sudo systemctl enable --now docker

After these commands i tested is Docker working with: 

sudo docker run hello-world.

After that i downloaded SearXNG Docker image and started it with:

sudo docker run -d \
  --name searxng \
  -p 8080:8080 \
  -e SEARXNG_BASE_URL=http://localhost:8080/ \
  searxng/searxng:latest

and tested is it working or not with:

sudo docker ps
sudo docker stats --no-stream

I configured Ngnix to guide internet traffic from http://193.166.25.81/salainenhakukone/ to SearXNG Docker wich listens port 8080.
I had to congifure little bit with this: 

sudo docker run -d \
  --name searxng \
  -p 8080:8080 \
  -e SEARXNG_BASE_URL=http://localhost:8080/ \
  searxng/searxng:latest

I checked is Docker working with:

sudo docker ps
sudo docker stats --no-stream

NGINX REVERSE PROXY

I configured Ngnix with:

location = /salainenhakukone {
    return 301 /salainenhakukone/;
}

location /salain

and tested it with: sudo nginx -t
and after test was succesfull i reloaded with: sudo systemctl reload nginx
SearXNG is available from http://193.166.25.81/salainenhakukone/

TASK B

I got srv107.dyn.oulu.net and i connected it with my own servers public ip wich is 193.166.25.81.

I downloaded wildcard certificate wich is needed to access dyn.oulu.net sites and i installed it to ngnix use. Https connection is working in port 443.
sudo chmod 600 /etc/nginx/ssl/dyn.oulu.net.key
sudo chmod 644 /etc/nginx/ssl/dyn.oulu.net.pem

1. HTTPS
   dns: https://srv107.dyn.oulu.net
   document root: /var/www/srv107
   html: /var/www/srv107/index.html

2. HTTP
   dns: http://fip-193-166-25-81.kaj.poutavm.fi
   document root: /var/www/fip
   html: /var/www/fip/index.html

I had to open firewall from Pouta security group settings for HTTPS traffic. And i tested connection with powershell.
I added this rule:

Direction: Ingress
Protocol: TCP
Port: 443
CIDR: 0.0.0.0/0

Test-NetConnection srv107.dyn.oulu.net -Port 443




