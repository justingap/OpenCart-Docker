# OpenCart - Local Build w/Docker
**WARNING**: This build is **not** intended for use in a production environment. It should only be used for local development and testing. Any use contrary to this stated purpose is at the user's own risk.

## Requirements
- Docker
- Web browser
- A pure heart and a dream

## Building the container
1. Clone this repo to your local machine
2. Navigate to your new directory in your Terminal
3. Run `docker-compose up -d --build` to build out the container

## Completing the install
Open http://localhost:8080 in your browser and walk through the OpenCart installer. Use these DB settings:
- Host: db
- Database: opencart
- User: opencart
- Password: secret

## Post install cleanup
After completing the installer, OpenCart should prompt you to remove your installation directory and complete cleanup. Just follow the prompts.

## Installing the Afterpay plugin
[Download the Afterpay OC Plugin](https://www.opencart.com/index.php?route=marketplace/extension/info&extension_id=41568)

### Need help?
[Afterpay Developer Docs > OpenCart Platform Guide](https://developers.afterpay.com/afterpay-online-developer/guides/platforms/other-platforms/opencart#afterpay-on-your-checkout-page)