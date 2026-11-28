:- encoding(utf8).

:- use_module(library(csv)).
:- ensure_loaded('pizza-BOM.pl').

export_stats(MaxNumberOfOrders):-
    findall(
        row(I, ExecutionTime, G, A_Star_Weight),
        (
            between(0,MaxNumberOfOrders,I),
            retractall(order(_, _, _, _)),
            generate_test_orders(I, _),
            get_time(StartTime),
            schedule_pizzas(_),
            get_time(EndTime),
            ExecutionTime is EndTime - StartTime,
            last_metric_g(G),
            last_metric_w(A_Star_Weight),
            retractall(last_metric_g(_)),
            retractall(last_metric_w(_))
        ),
        Data
    ),
    csv_write_file('performance_pizza-BOM.csv', Data).
    