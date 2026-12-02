FROM swipl:latest
WORKDIR /IARTI-8126Lucas
COPY . .

# Descomentar se eu quiser implementar como um servidor
# EXPOSE 8080

CMD ["swipl", "pizza-BOM.pl"]
