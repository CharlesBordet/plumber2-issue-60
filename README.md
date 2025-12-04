Build the image:

```bash
docker build -t test .
```

Run the container:

```bash
docker run --rm -p 8080:8080 test
```

