# ACC High Tech Imaging (HTI) FHIR Implementation Guide

FHIR R4 IG (FSH/SUSHI) for HTI supplier submissions to ACC, implementing *SC - High Tech Imaging - FHIR Alignment* v0.1. Structured like the ICP IG (`integration-services-accnz/icp`).

- Profiles: `input/fsh/profiles` | Extensions: `input/fsh/extensions` | Terminology: `input/fsh/vocabulary` | Examples: `input/fsh/examples`
- Narrative: `input/pagecontent`; open design questions: `input/pagecontent/open-issues.md`
- Planning (planning-with-files): `.planning/`

## Build
```bash
npm i -g fsh-sushi
./_build.sh          # SUSHI only
./_build.sh full     # + HL7 IG Publisher (Java 17)
```
Behind the ACC proxy set `NODE_EXTRA_CA_CERTS=/etc/ssl/certs/ca-certificates.crt`.
CI: `.github/workflows/sushi.yaml` (compile check), `main.yaml` (publish to ACC Nexus, manual - same as ICP).

## Docker
```bash
./docker-build.sh                              # copies host corporate CA into ./certs, builds image
docker run --rm -p 8080:8080 hti-fhir-ig       # http://localhost:8080
```
Multi-stage: SUSHI + IG Publisher (Java 17, Jekyll) build, nginx-unprivileged serves `output/`. Pin the publisher with `--build-arg PUBLISHER_VERSION=2.0.x`.
