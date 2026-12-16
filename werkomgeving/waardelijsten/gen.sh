# Fetch libraries
if [ ! -d "../libs" ]; then
  mkdir -v ../libs
fi
if [ ! -f "../libs/rdf2xml.jar" ]; then
  curl -L -k https://github.com/architolk/rdf2xml/releases/download/v1.1.0/rdf2xml.jar -o ../libs/rdf2xml.jar
fi
if [ ! -f "../libs/mim2graphml.xsl" ]; then
  curl -L -k https://raw.githubusercontent.com/architolk/mimtools/refs/heads/main/mim2graphml.xsl -o ../libs/mim2graphml.xsl
fi

# Make graphml diagram
#java -jar ../libs/rdf2xml.jar mim-rdf/buis.ttl media/buis.graphml ../libs/mim2graphml.xsl add media/buis-edited.graphml
#java -jar ../libs/rdf2xml.jar mim-rdf/athletiek.ttl media/athletiek.graphml ../libs/mim2graphml.xsl add media/athletiek-edited.graphml
java -jar ../libs/rdf2xml.jar mim-rdf/organisatie.ttl media/organisatie.graphml ../libs/mim2graphml.xsl add media/organisatie-edited.graphml
