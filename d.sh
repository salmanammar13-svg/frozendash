set -e
cd ~ && rm -rf fd && git clone -q https://github.com/salmanammar13-svg/frozendash fd
cd fd && mkdir -p public && cp index.html privacy.html icon.jpg public/
printf '{"hosting":{"public":"public","cleanUrls":true}}' > firebase.json
firebase --version
firebase deploy --only hosting --project frozendash-42ad7 --non-interactive
