
#!/bin/bash
COMP="ocid1.tenancy.oc1..aaaaaaaahdeqgnoemozyguz5xvy57ecaln7wspmwztq3rspoo7kmlxuscjrq"
AD="PpAa:EU-TURIN-1-AD-1"
SUBNET="ocid1.subnet.oc1.eu-turin-1.aaaaaaaapxeq5p5tehvwzyqsr3mifmxv734pmgnita3gvhhv3ugxryvi3ovq"
IMAGE="ocid1.image.oc1.eu-turin-1.aaaaaaaazset3oau6wgfoh4ox7j3phvr6cu2wlkjb4tidvcegefrdczt57ka"

N=$(oci compute instance list --compartment-id "$COMP" \
  --display-name mia-istanza \
  --query "data[?\"lifecycle-state\"!='TERMINATED'] | length(@)" --raw-output)
if [ "$N" -gt 0 ]; then echo "Istanza già creata"; exit 0; fi

oci compute instance launch \
  --compartment-id "$COMP" \
  --availability-domain "$AD" \
  --shape VM.Standard.A1.Flex \
  --shape-config '{"ocpus":2,"memoryInGBs":10}' \
  --subnet-id "$SUBNET" \
  --image-id "$IMAGE" \
  --assign-public-ip true \
  --ssh-authorized-keys-file key.pub \
  --display-name mia-istanza
