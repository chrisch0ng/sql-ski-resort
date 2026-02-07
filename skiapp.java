import java.sql.* ;
import java.util.Scanner;  // importing scanner class to take in input from a user for use in menu option

// Christopher Chong, 260976714

class skiapp
{
    public static void main ( String [] args ) throws SQLException
    {
        // Unique table names.  Either the user supplies a unique identifier as a command line argument, or the program makes one up.
        String tableName = "";
        int sqlCode=0;      // Variable to hold SQLCODE
        String sqlState="00000";  // Variable to hold SQLSTATE

        if ( args.length > 0 )
            tableName += args [ 0 ] ;
        else
            tableName += "exampletbl";

        // Register the driver.  You must register the driver before you can use it.
        try { DriverManager.registerDriver ( new com.ibm.db2.jcc.DB2Driver() ) ; }
        catch (Exception cnfe){ System.out.println("Class not found"); }

        // This is the url you must use for DB2.
        //Note: This url may not valid now ! Check for the correct year and semester and server name.
        String url = "jdbc:db2://winter2024-comp421.cs.mcgill.ca:50000/comp421";

        // **** REMEMBER to remove your user id and password before submitting your code!!
        String your_userid ; //= "cs421g36";
        String your_password ; //= ; the group password has been removed
        //AS AN ALTERNATIVE, you can just set your password in the shell environment in the Unix (as shown below) and read it from there.
        //$  export SOCSPASSWD=yoursocspasswd 
        if(your_userid == null && (your_userid = System.getenv("SOCSUSER")) == null)
        {
            System.err.println("Error!! do not have a password to connect to the database!");
            System.exit(1);
        }
        if(your_password == null && (your_password = System.getenv("SOCSPASSWD")) == null)
        {
            System.err.println("Error!! do not have a password to connect to the database!");
            System.exit(1);
        }
        Connection con = DriverManager.getConnection (url,your_userid,your_password) ;
        Statement statement = con.createStatement ( ) ;



        // set up scanner to take in input from a user after sending out a menu for them to select from
        Scanner scan = new Scanner (System.in);


        while(true){
            // print out a menu of options so user knows what each response does
            System.out.println("Ski Reservation Main Menu");
            System.out.println("    1. Look Up a Skier's Reservations by Skier's name");
            System.out.println("    2. Rent a new Piece of Equipment for Skier");
            System.out.println("    3. Returning a piece of equipment, given the equipmentID on the equipment ");
            System.out.println("    4. Give list of restaurants in a certain price range, and also choose one of those to add to skier's reservation");
            System.out.println("    5. Cancel your restaurant reservation given your name, the restaurant, and reserved time");
            System.out.println("    6. Update the cost of your restaurant reservation given your name, the restaurant, and how much money was spent");
            System.out.println("    7. Quit");
            System.out.println("Please enter your chosen option (ie. press 5 then press enter)");


            // take in input from the user to decide what to do next
            Integer input = Integer.valueOf(scan.nextLine());

            // handle option 1
            if (input == 1){
                try
                {
                    System.out.println("Please enter the name of the skier: ");

                    String inputName = scan.nextLine();
                    String querySQL = "SELECT reservationID, totalPrice, name, arrivalDate, departureDate " +
                            "from RESERVATION R , ACCOUNT A " +
                            "WHERE NAME = \'" + inputName + "\' AND A.accountID = R.accountID";
                    System.out.println ("Executed SQL : " + querySQL + "\n") ;
                    java.sql.ResultSet rs = statement.executeQuery ( querySQL ) ;



                    while (rs.next()) {
                        int id = rs.getInt("reservationID");
                        int price = rs.getInt("totalPrice");
                        String name = rs.getString("name");
                        String startDate = rs.getString("arrivalDate");
                        String endDate = rs.getString("departureDate");

                        System.out.println("\nOption 1 Result - Id: " + id + " with price: " + price + " belonging to name: " + name

                        + " starting on date: " + startDate + " and ending on date: " + endDate + "\n");

                    }



                }
                catch (SQLException e)
                {
                    sqlCode = e.getErrorCode(); // Get SQLCODE
                    sqlState = e.getSQLState(); // Get SQLSTATE

                    // Your code to handle errors comes here;
                    // something more meaningful than a print would be good
                    System.out.println("Code: " + sqlCode + "  sqlState: " + sqlState);
                    System.out.println(e);
                }

            } else if (input == 2){


                try
                {
                    System.out.println("Please enter the name of the skier: ");

                    String inputName = scan.nextLine();

                    System.out.println("\nPlease enter the type of the equipment being rented: ");
                    String equipType = scan.nextLine();
                    System.out.println("\nPlease enter the size of the equipment: ");
                    String equipSize = scan.nextLine();

                    // get the equipmentIDS for equipment that fit the description of what we need
                    String querySQL = "SELECT equipmentID " +
                            "from RENTAL_EQUIPMENT " +
                            "WHERE equipmentType = \'" + equipType + "\' AND equipmentSize = \'" + equipSize + "\' AND equipmentAvailability = 'available'";
                    System.out.println ("Executed SQL : " + querySQL + "\n") ;


                    java.sql.ResultSet rs = statement.executeQuery ( querySQL ) ;

                    int equipment = 0;
                    while(rs.next()){
                        equipment = rs.getInt("equipmentID");
                        System.out.println(equipment + " is the equipmentID for the equipment available to be rented");
                    }

                    String getSkierIdSQL = "SELECT skierID " +
                            "from  account a, skier_account s " +
                            "WHERE a.name = \'" + inputName +"\' AND a.accountID = s.accountID";
                    System.out.println ("Executed SQL : " + getSkierIdSQL + "\n") ;

                    rs = statement.executeQuery ( getSkierIdSQL ) ;

                    int skierID = 0 ;
                    while(rs.next()){
                        skierID = rs.getInt("skierID");
                        System.out.println(skierID + " is the ID matching the skier's name");
                    }

                    String updateSQL = "UPDATE RENTAL_EQUIPMENT SET equipmentAvailability = 'unavailable', skierID = " + skierID +
                            " WHERE equipmentID = " + equipment;
                    System.out.println ("Executed SQL : " + updateSQL + "\n") ;
                    statement.executeUpdate ( updateSQL ) ;

                    System.out.println ( "\nRental Equipment has been updated, please bring back your equipment in good condition \n" ) ;



                }
                catch (SQLException e)
                {
                    sqlCode = e.getErrorCode(); // Get SQLCODE
                    sqlState = e.getSQLState(); // Get SQLSTATE

                    // Your code to handle errors comes here;
                    // something more meaningful than a print would be good
                    System.out.println("Code: " + sqlCode + "  sqlState: " + sqlState);
                    System.out.println(e);
                }
            } else if (input == 3){
                // case where we're trying to return a piece of equipment and we have the equipmentID



                try
                {
                    System.out.println("Please enter the id code attached to the equipment being returned: ");

                    String equipmentID = scan.nextLine();

                    String updateSQL = "UPDATE RENTAL_EQUIPMENT SET equipmentAvailability = 'available'" +
                            " WHERE equipmentID = " + equipmentID;
                    System.out.println ("Executed SQL : " + updateSQL + "\n") ;
                    statement.executeUpdate ( updateSQL ) ;

                    System.out.println ( "\nRental Equipment has been updated, thanks for returning your equipment \n" ) ;



                }
                catch (SQLException e)
                {
                    sqlCode = e.getErrorCode(); // Get SQLCODE
                    sqlState = e.getSQLState(); // Get SQLSTATE

                    // Your code to handle errors comes here;
                    // something more meaningful than a print would be good
                    System.out.println("Code: " + sqlCode + "  sqlState: " + sqlState);
                    System.out.println(e);
                }
            } else if (input == 4){

                try
                {
                    System.out.println("\nPlease enter the name of the skier: ");

                    String inputName = scan.nextLine();

                    System.out.println("\nPlease enter the price range of restaurants you want (high, mid, low): ");

                    String priceRange = scan.nextLine();

                    String getValidRestaurants = "SELECT restaurant_name " +
                            "from  restaurant  " +
                            "WHERE price_range = \'" + priceRange +"\' ";


                    System.out.println ("Executed SQL : " + getValidRestaurants + "\n") ;
                    java.sql.ResultSet rs = statement.executeQuery ( getValidRestaurants ) ;

                    System.out.println("\nThe following restaurants fit your price : ");

                    String validRestaurant = "";
                    while(rs.next()){
                        validRestaurant = rs.getString("restaurant_name");
                        System.out.println(validRestaurant + " matches your requirements");
                    }

                    System.out.println("\nSelect which restaurant you'd like a reservation at (from the above choices): ");
                    String chosenRestaurant = scan.nextLine();

                    System.out.println("\nWhat time would you like to reserve? ");
                    String reservedTime = scan.nextLine();


                    String getSkierID = "SELECT skierID " +
                            "from  account a, skier_account s " +
                            "WHERE a.name = \'" + inputName +"\' AND a.accountID = s.accountID";




                    rs = statement.executeQuery ( getSkierID ) ;

                    System.out.println ("Executed SQL : " + getSkierID + "\n") ;

                    int skierID = 0 ;
                    while(rs.next()){
                        skierID = rs.getInt("skierID");
                        System.out.println(skierID + " is the ID matching the skier's name");
                    }



                    String getReservationID = "SELECT reservationID " +
                            "from  skier_reservation " +
                            "WHERE skierID = \'" + skierID +"\' ";




                    rs = statement.executeQuery ( getReservationID ) ;

                    System.out.println ("Executed SQL : " + getReservationID + "\n") ;

                    int reservationID = 0 ;
                    while(rs.next()){
                        reservationID = rs.getInt("reservationID");
                        System.out.println(reservationID + " is the ID matching the skier's name");
                    }



                    /*
                    String insertSQL = "INSERT INTO RESERVATION_RESTAURANT VALUES( reservationID = \'" + reservationID +"\' " +
                            ", skierID = \'" + skierID +"\'" +
                            ", price = \'" + priceRange +"\'" +
                            ", reservedTime = \'" + reservedTime +"\' )" ;

                     */
                    String insertSQL = "INSERT INTO RESERVATION_RESTAURANT VALUES( " + reservationID +" " +
                            ",  \'" + chosenRestaurant +"\' " +
                            ", 0 " +
                            ",  \'" + reservedTime +"\' )" ;


                    System.out.println ("Executed SQL : " + insertSQL + "\n") ;
                    statement.executeUpdate ( insertSQL ) ;

                    System.out.println ( "\nYour reservation at " + chosenRestaurant + " has been booked at time: " + reservedTime + " under reservation ID: " + reservationID ) ;



                }
                catch (SQLException e)
                {
                    sqlCode = e.getErrorCode(); // Get SQLCODE
                    sqlState = e.getSQLState(); // Get SQLSTATE

                    // Your code to handle errors comes here;
                    // something more meaningful than a print would be good
                    System.out.println("Code: " + sqlCode + "  sqlState: " + sqlState);
                    System.out.println(e);
                }






            } else if (input == 5){
                // cancelling a reservation

                try
                {
                    System.out.println("To cancel your reservation,  provide your name: ");

                    String inputName = scan.nextLine();

                    System.out.println("\nEnter the restaurant : ");

                    String restaurant = scan.nextLine();

                    System.out.println("\nEnter the time you were booked for: ");

                    String assigned_time = scan.nextLine();



                    String getSkierID = "SELECT skierID " +
                            "from  account a, skier_account s " +
                            "WHERE a.name = \'" + inputName +"\' AND a.accountID = s.accountID";




                    java.sql.ResultSet rs = statement.executeQuery ( getSkierID ) ;

                    System.out.println ("Executed SQL : " + getSkierID + "\n") ;

                    int skierID = 0 ;
                    while(rs.next()){
                        skierID = rs.getInt("skierID");
                        System.out.println(skierID + " is the ID matching the skier's name");
                    }

                    String getReservationID = "SELECT reservationID " +
                            "from  skier_reservation " +
                            "WHERE skierID = \'" + skierID +"\' ";

                    rs = statement.executeQuery ( getReservationID ) ;

                    System.out.println ("Executed SQL : " + getReservationID + "\n") ;

                    int reservationID = 0 ;
                    while(rs.next()){
                        reservationID = rs.getInt("reservationID");
                        System.out.println(reservationID + " is the ID matching the skier's name");
                    }




                    String updateSQL = "DELETE FROM reservation_restaurant " +
                            "WHERE reservationID = " + reservationID +
                            " AND restaurant_name = \'" + restaurant +"\' " +
                            " AND reservedTime = \'" + assigned_time +"\' ";

                    System.out.println ("Executed SQL : " + updateSQL + "\n") ;
                    statement.executeUpdate ( updateSQL ) ;

                    System.out.println ( "Your reservation at " + restaurant + " associated with reservation ID " + reservationID
                            + " has been cancelled \n" ) ;



                }
                catch (SQLException e)
                {
                    sqlCode = e.getErrorCode(); // Get SQLCODE
                    sqlState = e.getSQLState(); // Get SQLSTATE

                    // Your code to handle errors comes here;
                    // something more meaningful than a print would be good
                    System.out.println("Code: " + sqlCode + "  sqlState: " + sqlState);
                    System.out.println(e);

                }
            } else if (input == 6){
                try
                {
                    System.out.println("\nTo cancel your reservation,  provide your name: ");

                    String inputName = scan.nextLine();

                    System.out.println("\nEnter the restaurant : ");

                    String restaurant = scan.nextLine();

                    System.out.println("\nHow much was spent on the meal : ");

                    Integer current_price = Integer.valueOf(scan.nextLine());




                    String getSkierID = "SELECT skierID " +
                            "from  account a, skier_account s " +
                            "WHERE a.name = \'" + inputName +"\' AND a.accountID = s.accountID";




                    java.sql.ResultSet rs = statement.executeQuery ( getSkierID ) ;

                    System.out.println ("Executed SQL : " + getSkierID + "\n") ;

                    int skierID = 0 ;
                    while(rs.next()){
                        skierID = rs.getInt("skierID");
                        System.out.println(skierID + " is the ID matching the skier's name");
                    }

                    String getReservationID = "SELECT reservationID " +
                            "from  skier_reservation " +
                            "WHERE skierID = \'" + skierID +"\' ";

                    rs = statement.executeQuery ( getReservationID ) ;

                    System.out.println ("Executed SQL : " + getReservationID + "\n") ;

                    int reservationID = 0 ;
                    while(rs.next()){
                        reservationID = rs.getInt("reservationID");
                        System.out.println(reservationID + " is the ID matching the skier's name");
                    }




                    String updateSQL = "UPDATE reservation_restaurant " +
                            "SET price = " + current_price +
                            " WHERE reservationID = " + reservationID +
                            " AND restaurant_name = \'" + restaurant +"\' ";

                    System.out.println ("Executed SQL : " + updateSQL + "\n") ;
                    statement.executeUpdate ( updateSQL ) ;

                    System.out.println ( "The cost of your reservation at " + restaurant + " associated with reservation ID " + reservationID
                            + " has been updated to: " + current_price + "\n" ) ;



                }
                catch (SQLException e)
                {
                    sqlCode = e.getErrorCode(); // Get SQLCODE
                    sqlState = e.getSQLState(); // Get SQLSTATE

                    // Your code to handle errors comes here;
                    // something more meaningful than a print would be good
                    System.out.println("Code: " + sqlCode + "  sqlState: " + sqlState);
                    System.out.println(e);

                }
            }


            else if (input == 7) {
                // quits the menu and ends connection
                System.out.println(" You have quit out of the Ski Reservation Main Menu! ");
                break;
            }
        }


        // Don't forget to close the statement + connection or else points could be docked
        statement.close ( ) ;
        con.close ( ) ;
    }
}
