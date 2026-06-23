#! /bin/bash

PSQL="psql --username=freecodecamp --dbname=salon -t -c"

echo -e "\n~~~~ Beauty Salon ~~~~\n"

MAIN_MENU() {
  MESSAGE=$1
  if [[ $MESSAGE ]]; then
    echo -e "\n$MESSAGE Select one of our services:\n"
  else
    echo -e "\nSelect one of our services:\n"
  fi

  echo -e "1) Haircut and Styling\n2) Manicure and Pedicure\n3) Hair Coloring\n4) Exit\n"
  read SERVICE_ID_SELECTED

  case $SERVICE_ID_SELECTED in
  1) SET_APPOINTMENT "Haircut and Styling" ;;
  2) SET_APPOINTMENT "Manicure and Pedicure" ;;
  3) SET_APPOINTMENT "Hair Coloring" ;;
  4) echo "Thanks for stopping by!" ;;
  *) MAIN_MENU "We do not have that option." ;;
  esac
}

SET_APPOINTMENT() {
  SERVICE=$1

  echo "What's your phone number?"
  read CUSTOMER_PHONE

  CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$CUSTOMER_PHONE'")

  if [[ ! $CUSTOMER_NAME ]]; then
    echo "I don't have a record for that phone number, what's your name?"
    read CUSTOMER_NAME

    INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO customers(name, phone) VALUES ('$CUSTOMER_NAME', '$CUSTOMER_PHONE')")
  fi

  echo "Hi $CUSTOMER_NAME! What time would you like your $SERVICE?"
  read SERVICE_TIME

  INSERT_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(time, service_id, customer_id) VALUES ('$SERVICE_TIME', (SELECT service_id FROM services WHERE name = '$SERVICE'), (SELECT customer_id FROM customers WHERE phone = '$CUSTOMER_PHONE'))")

  echo "I have put you down for a $SERVICE at $SERVICE_TIME, $CUSTOMER_NAME."
}

MAIN_MENU
