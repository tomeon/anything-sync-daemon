FROM archlinux:latest

RUN pacman -Syu --noconfirm --needed openssh sudo \
    && pacman -Scc --noconfirm \
    && systemctl enable sshd.service \
    && systemctl mask systemd-firstboot.service

RUN useradd --create-home --user-group --shell /bin/bash vagrant \
    && (umask 0337 && echo 'vagrant ALL=(ALL:ALL) NOPASSWD: ALL' > /etc/sudoers.d/vagrant) \
    && install -d -m 0700 --owner vagrant --group vagrant ~vagrant/.ssh \
    && install -d -m 0700 --owner vagrant --group vagrant /vagrant

ADD --chmod=0600 --chown=vagrant:vagrant https://raw.githubusercontent.com/hashicorp/vagrant/main/keys/vagrant.pub /home/vagrant/.ssh/authorized_keys

EXPOSE 22
