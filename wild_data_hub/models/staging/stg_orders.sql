version: 2

models:
  - name: stg_orders
    description: "Commandes nettoyées - une ligne par commande."
    columns:
      - name: order_id
        description: "Identifiant unique de la commande"
        tests:
          - not_null
          - unique

      - name: customer_id
        description: "Référence au client"
        tests:
          - not_null
          - relationships:
              to: ref('stg_customers')
              field: customer_id

      - name: status
        tests:
          - accepted_values:
              values: ['completed', 'returned', 'return_pending', 'placed', 'shipped']

      - name: order_date
        tests:
          - not_null