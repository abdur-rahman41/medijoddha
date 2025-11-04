import 'package:intl/intl.dart';

class TimeFormatter {

  static String convertTime(String hour,String minute){
    int converttedHour = int.parse(hour);
    String amOrPm = 'AM';
    if(converttedHour>12){
      converttedHour -= 12;
      amOrPm = 'PM';
    }
    if(converttedHour.toString().length == 1){
      return '0$converttedHour:$minute $amOrPm';
    }
    return '$converttedHour:$minute $amOrPm';
  }

  static String convertDate(String dateTime){
    
    String date = dateTime.split(' ')[0].toString();
    String year = date.split('-')[0];
    String month = date.split('-')[1];
    String day = date.split('-')[2];

    return '$day ${months[month.toString()]} $year';
  }
  static String convertBackendDate(String dateTime){
    
    String date = dateTime.split('T')[0].toString();
    String year = date.split('-')[0];
    String month = date.split('-')[1];
    String day = date.split('-')[2];

    return '$day ${months[month.toString()]} $year';
  }

  static String convertSecondtoMinute(String seconds){

    int totalSeconds = int.parse(seconds);

    int hours = totalSeconds ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;
    int remainingSeconds = totalSeconds % 60;

    String h = hours.toString().padLeft(2, '0');
    String m = minutes.toString().padLeft(2, '0');
    String s = remainingSeconds.toString().padLeft(2, '0');

    return "$h:$m:$s";
  }

  static String calculateFutureTime(String second) {
    
    int totalSeconds = int.parse(second);

    int hours = totalSeconds ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;
    int seconds = totalSeconds % 60;

    DateTime futureTime = DateTime.now().add(
      Duration(hours: hours, minutes: minutes, seconds: seconds),
    );

    return DateFormat('hh:mm a').format(futureTime);
  }

}

Map<String,String> months = {
  '01' : 'Jan',
  '02' : 'Feb',
  '03' : 'Mar',
  '04' : 'Apr',
  '05' : 'May',
  '06' : 'Jun',
  '07' : 'Jul',
  '08' : 'Aug',
  '09' : 'Sep',
  '10' : 'Oct',
  '11' : 'Nov',
  '12' : 'Dec',
};