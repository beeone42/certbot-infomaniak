certbot-infomaniak
==================

docker image with infomaniak plugin


Docker
------

In order to create a docker container with a certbot-dns-infomaniak installation,
create an empty directory with the following ``Dockerfile``:

.. code-block:: docker

    FROM certbot/certbot
    RUN pip install certbot-dns-infomaniak

Proceed to build the image::

    docker build -t beeone/certbot-infomaniak:latest .
    docker push beeone/certbot-infomaniak:latest

Once that's finished, the application can be run as follows::

    docker run --rm \
       -v /etc/letsencrypt:/etc/letsencrypt \
       -v ./infomaniak.ini:/etc/infomaniak.ini:ro \
       --cap-drop=all \
       beeone/certbot-infomaniak certonly \
       --authenticator dns-infomaniak \
       --dns-infomaniak-credentials /etc/infomaniak.ini \
       --no-self-upgrade \
       --keep-until-expiring --non-interactive --expand \
       --server https://acme-v02.api.letsencrypt.org/directory \
       --agree-tos --email "alert@mydomain.com" \
       -d '*.example.com' -d example.com
 
