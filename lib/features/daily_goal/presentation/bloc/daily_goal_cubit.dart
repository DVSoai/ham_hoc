import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';

typedef DailyGoalState = ({int xp, bool reminder, int hour, int minute});

@injectable
class DailyGoalCubit extends Cubit<DailyGoalState> {
  DailyGoalCubit() : super((xp: 20, reminder: true, hour: 20, minute: 0));

  void selectXp(int xp) => emit((
    xp: xp,
    reminder: state.reminder,
    hour: state.hour,
    minute: state.minute,
  ));

  void setReminder(bool enabled) => emit((
    xp: state.xp,
    reminder: enabled,
    hour: state.hour,
    minute: state.minute,
  ));

  void setTime(int hour, int minute) => emit((
    xp: state.xp,
    reminder: state.reminder,
    hour: hour,
    minute: minute,
  ));
}
