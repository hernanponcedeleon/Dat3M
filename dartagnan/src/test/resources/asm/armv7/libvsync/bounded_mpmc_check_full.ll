; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_full.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_full.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }
%struct.run_info_t = type { i32, i32, i8, ptr }
%struct.cpu_set_t = type { [32 x i32] }

@g_val = dso_local global [9000 x i32] zeroinitializer, align 4
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 4
@g_buf = dso_local global [9000 x ptr] zeroinitializer, align 4
@.str = private unnamed_addr constant [24 x i8] c"ret == QUEUE_BOUNDED_OK\00", align 1
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/queue/bounded_mpmc_check_full.c\00", align 1
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1
@.str.2 = private unnamed_addr constant [22 x i8] c"(dequeued % 10U) == 1\00", align 1
@.str.3 = private unnamed_addr constant [26 x i8] c"dequeued <= (6 * 10U + 1)\00", align 1
@.str.4 = private unnamed_addr constant [26 x i8] c"ret == QUEUE_BOUNDED_FULL\00", align 1
@.str.5 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1
@.str.6 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1
@.str.7 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_mpmc.h\00", align 1
@__PRETTY_FUNCTION__.bounded_mpmc_init = private unnamed_addr constant [61 x i8] c"void bounded_mpmc_init(bounded_mpmc_t *, void **, vuint32_t)\00", align 1
@.str.8 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1
@.str.9 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1
@g_go = internal global %struct.vatomic32_s zeroinitializer, align 4
@.str.10 = private unnamed_addr constant [30 x i8] c"0 && \22failed to set affinity\22\00", align 1
@.str.11 = private unnamed_addr constant [50 x i8] c"/opt/libvsync/test/include/test/thread_launcher.h\00", align 1
@__PRETTY_FUNCTION__.set_cpu_affinity = private unnamed_addr constant [31 x i8] c"void set_cpu_affinity(vsize_t)\00", align 1

; Function Attrs: noinline nounwind optnone
define dso_local ptr @writer(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %7 = load ptr, ptr %2, align 4
  %8 = ptrtoint ptr %7 to i32
  store i32 %8, ptr %3, align 4
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2)
  store i32 0, ptr %5, align 4
  br label %9

9:                                                ; preds = %31, %1
  %10 = load i32, ptr %5, align 4
  %11 = icmp ult i32 %10, 1500
  br i1 %11, label %12, label %34

12:                                               ; preds = %9
  %13 = load i32, ptr %3, align 4
  %14 = mul i32 %13, 1500
  %15 = load i32, ptr %5, align 4
  %16 = add i32 %14, %15
  store i32 %16, ptr %6, align 4
  %17 = load i32, ptr %3, align 4
  %18 = mul i32 %17, 10
  %19 = load i32, ptr %5, align 4
  %20 = add i32 %18, %19
  %21 = add i32 %20, 1
  %22 = load i32, ptr %6, align 4
  %23 = getelementptr inbounds [9000 x i32], ptr @g_val, i32 0, i32 %22
  store i32 %21, ptr %23, align 4
  br label %24

24:                                               ; preds = %29, %12
  %25 = load i32, ptr %6, align 4
  %26 = getelementptr inbounds [9000 x i32], ptr @g_val, i32 0, i32 %25
  %27 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %26)
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  call void @xbo_backoff(ptr noundef %4, ptr noundef @xbo_nop, ptr noundef @sched_yield)
  br label %24, !llvm.loop !6

30:                                               ; preds = %24
  call void @xbo_reset(ptr noundef %4)
  br label %31

31:                                               ; preds = %30
  %32 = load i32, ptr %5, align 4
  %33 = add i32 %32, 1
  store i32 %33, ptr %5, align 4
  br label %9, !llvm.loop !8

34:                                               ; preds = %9
  ret ptr null
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_init(ptr noundef %0, i32 noundef %1, i32 noundef %2, i32 noundef %3) #0 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store i32 %2, ptr %7, align 4
  store i32 %3, ptr %8, align 4
  %9 = load i32, ptr %6, align 4
  %10 = load ptr, ptr %5, align 4
  %11 = getelementptr inbounds %struct.xbo_s, ptr %10, i32 0, i32 3
  store i32 %9, ptr %11, align 4
  %12 = load ptr, ptr %5, align 4
  %13 = getelementptr inbounds %struct.xbo_s, ptr %12, i32 0, i32 0
  store i32 %9, ptr %13, align 4
  %14 = load i32, ptr %7, align 4
  %15 = load ptr, ptr %5, align 4
  %16 = getelementptr inbounds %struct.xbo_s, ptr %15, i32 0, i32 1
  store i32 %14, ptr %16, align 4
  %17 = load i32, ptr %8, align 4
  %18 = load ptr, ptr %5, align 4
  %19 = getelementptr inbounds %struct.xbo_s, ptr %18, i32 0, i32 2
  store i32 %17, ptr %19, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_enq(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store ptr %1, ptr %5, align 4
  %8 = load ptr, ptr %4, align 4
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 0
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9)
  store i32 %10, ptr %6, align 4
  %11 = load i32, ptr %6, align 4
  %12 = load ptr, ptr %4, align 4
  %13 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %12, i32 0, i32 3
  %14 = call i32 @vatomic32_read_rlx(ptr noundef %13)
  %15 = sub i32 %11, %14
  %16 = load ptr, ptr %4, align 4
  %17 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %16, i32 0, i32 5
  %18 = load i32, ptr %17, align 4
  %19 = icmp eq i32 %15, %18
  br i1 %19, label %20, label %21

20:                                               ; preds = %2
  store i32 1, ptr %3, align 4
  br label %50

21:                                               ; preds = %2
  %22 = load i32, ptr %6, align 4
  %23 = add i32 %22, 1
  store i32 %23, ptr %7, align 4
  %24 = load ptr, ptr %4, align 4
  %25 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %24, i32 0, i32 0
  %26 = load i32, ptr %6, align 4
  %27 = load i32, ptr %7, align 4
  %28 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %25, i32 noundef %26, i32 noundef %27)
  %29 = load i32, ptr %6, align 4
  %30 = icmp ne i32 %28, %29
  br i1 %30, label %31, label %32

31:                                               ; preds = %21
  store i32 3, ptr %3, align 4
  br label %50

32:                                               ; preds = %21
  %33 = load ptr, ptr %5, align 4
  %34 = load ptr, ptr %4, align 4
  %35 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %34, i32 0, i32 4
  %36 = load ptr, ptr %35, align 4
  %37 = load i32, ptr %6, align 4
  %38 = load ptr, ptr %4, align 4
  %39 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %38, i32 0, i32 5
  %40 = load i32, ptr %39, align 4
  %41 = urem i32 %37, %40
  %42 = getelementptr inbounds ptr, ptr %36, i32 %41
  store ptr %33, ptr %42, align 4
  %43 = load ptr, ptr %4, align 4
  %44 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %43, i32 0, i32 1
  %45 = load i32, ptr %6, align 4
  %46 = call i32 @vatomic32_await_eq_acq(ptr noundef %44, i32 noundef %45)
  %47 = load ptr, ptr %4, align 4
  %48 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %47, i32 0, i32 1
  %49 = load i32, ptr %7, align 4
  call void @vatomic32_write_rel(ptr noundef %48, i32 noundef %49)
  store i32 0, ptr %3, align 4
  br label %50

50:                                               ; preds = %32, %31, %20
  %51 = load i32, ptr %3, align 4
  ret i32 %51
}

; Function Attrs: noinline nounwind optnone
define internal void @xbo_backoff(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store ptr %1, ptr %5, align 4
  store ptr %2, ptr %6, align 4
  store i32 0, ptr %7, align 4
  br label %8

8:                                                ; preds = %17, %3
  %9 = load i32, ptr %7, align 4
  %10 = load ptr, ptr %4, align 4
  %11 = getelementptr inbounds %struct.xbo_s, ptr %10, i32 0, i32 1
  %12 = load i32, ptr %11, align 4
  %13 = icmp ult i32 %9, %12
  br i1 %13, label %14, label %20

14:                                               ; preds = %8
  %15 = load ptr, ptr %5, align 4
  %16 = call i32 %15()
  br label %17

17:                                               ; preds = %14
  %18 = load i32, ptr %7, align 4
  %19 = add i32 %18, 1
  store i32 %19, ptr %7, align 4
  br label %8, !llvm.loop !9

20:                                               ; preds = %8
  %21 = load ptr, ptr %4, align 4
  %22 = getelementptr inbounds %struct.xbo_s, ptr %21, i32 0, i32 3
  %23 = load i32, ptr %22, align 4
  %24 = icmp eq i32 %23, 0
  br i1 %24, label %25, label %26

25:                                               ; preds = %20
  br label %34

26:                                               ; preds = %20
  %27 = load ptr, ptr %4, align 4
  %28 = getelementptr inbounds %struct.xbo_s, ptr %27, i32 0, i32 3
  %29 = load i32, ptr %28, align 4
  %30 = load ptr, ptr %4, align 4
  %31 = getelementptr inbounds %struct.xbo_s, ptr %30, i32 0, i32 2
  %32 = load i32, ptr %31, align 4
  %33 = mul i32 %29, %32
  br label %34

34:                                               ; preds = %26, %25
  %35 = phi i32 [ 1, %25 ], [ %33, %26 ]
  %36 = load ptr, ptr %4, align 4
  %37 = getelementptr inbounds %struct.xbo_s, ptr %36, i32 0, i32 3
  store i32 %35, ptr %37, align 4
  %38 = load ptr, ptr %4, align 4
  %39 = getelementptr inbounds %struct.xbo_s, ptr %38, i32 0, i32 3
  %40 = load i32, ptr %39, align 4
  %41 = load ptr, ptr %4, align 4
  %42 = getelementptr inbounds %struct.xbo_s, ptr %41, i32 0, i32 1
  %43 = load i32, ptr %42, align 4
  %44 = icmp ugt i32 %40, %43
  br i1 %44, label %45, label %53

45:                                               ; preds = %34
  %46 = load ptr, ptr %4, align 4
  %47 = getelementptr inbounds %struct.xbo_s, ptr %46, i32 0, i32 1
  %48 = load i32, ptr %47, align 4
  %49 = load ptr, ptr %4, align 4
  %50 = getelementptr inbounds %struct.xbo_s, ptr %49, i32 0, i32 3
  store i32 %48, ptr %50, align 4
  %51 = load ptr, ptr %6, align 4
  %52 = call i32 %51()
  br label %53

53:                                               ; preds = %45, %34
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @xbo_nop() #0 {
  %1 = alloca i32, align 4
  store volatile i32 0, ptr %1, align 4
  %2 = load volatile i32, ptr %1, align 4
  ret i32 %2
}

; Function Attrs: nounwind
declare i32 @sched_yield() #1

; Function Attrs: noinline nounwind optnone
define internal void @xbo_reset(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %3 = load ptr, ptr %2, align 4
  %4 = getelementptr inbounds %struct.xbo_s, ptr %3, i32 0, i32 0
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %2, align 4
  %7 = getelementptr inbounds %struct.xbo_s, ptr %6, i32 0, i32 3
  store i32 %5, ptr %7, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i32, align 4
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  store i32 0, ptr %2, align 4
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 9000)
  call void @launch_threads(i32 noundef 6, ptr noundef @writer)
  store ptr null, ptr %3, align 4
  %5 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %3)
  store i32 %5, ptr %2, align 4
  %6 = load i32, ptr %2, align 4
  %7 = icmp eq i32 %6, 0
  br i1 %7, label %8, label %9

8:                                                ; preds = %0
  br label %10

9:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 74, ptr noundef @__PRETTY_FUNCTION__.main) #6
  unreachable

10:                                               ; preds = %8
  %11 = load ptr, ptr %3, align 4
  %12 = load i32, ptr %11, align 4
  store i32 %12, ptr %4, align 4
  %13 = load i32, ptr %4, align 4
  %14 = urem i32 %13, 10
  %15 = icmp eq i32 %14, 1
  br i1 %15, label %16, label %17

16:                                               ; preds = %10
  br label %18

17:                                               ; preds = %10
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 79, ptr noundef @__PRETTY_FUNCTION__.main) #6
  unreachable

18:                                               ; preds = %16
  %19 = load i32, ptr %4, align 4
  %20 = icmp ule i32 %19, 61
  br i1 %20, label %21, label %22

21:                                               ; preds = %18
  br label %23

22:                                               ; preds = %18
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 80, ptr noundef @__PRETTY_FUNCTION__.main) #6
  unreachable

23:                                               ; preds = %21
  %24 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %3)
  store i32 %24, ptr %2, align 4
  %25 = load i32, ptr %2, align 4
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %27, label %28

27:                                               ; preds = %23
  br label %29

28:                                               ; preds = %23
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 84, ptr noundef @__PRETTY_FUNCTION__.main) #6
  unreachable

29:                                               ; preds = %27
  %30 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %3)
  store i32 %30, ptr %2, align 4
  %31 = load i32, ptr %2, align 4
  %32 = icmp eq i32 %31, 1
  br i1 %32, label %33, label %34

33:                                               ; preds = %29
  br label %35

34:                                               ; preds = %29
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 88, ptr noundef @__PRETTY_FUNCTION__.main) #6
  unreachable

35:                                               ; preds = %33
  br label %36

36:                                               ; preds = %35
  br label %37

37:                                               ; preds = %36
  %38 = load i32, ptr %2, align 4
  br label %39

39:                                               ; preds = %37
  %40 = load i32, ptr %4, align 4
  br label %41

41:                                               ; preds = %39
  br label %42

42:                                               ; preds = %41
  br label %43

43:                                               ; preds = %42
  br label %44

44:                                               ; preds = %43
  br label %45

45:                                               ; preds = %44
  ret i32 0
}

; Function Attrs: noinline nounwind optnone
define internal void @bounded_mpmc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store ptr %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %7 = load ptr, ptr %5, align 4
  %8 = icmp ne ptr %7, null
  br i1 %8, label %9, label %11

9:                                                ; preds = %3
  br i1 true, label %10, label %11

10:                                               ; preds = %9
  br label %12

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #6
  unreachable

12:                                               ; preds = %10
  %13 = load i32, ptr %6, align 4
  %14 = icmp ne i32 %13, 0
  br i1 %14, label %15, label %17

15:                                               ; preds = %12
  br i1 true, label %16, label %17

16:                                               ; preds = %15
  br label %18

17:                                               ; preds = %15, %12
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #6
  unreachable

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 4
  %20 = load ptr, ptr %4, align 4
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 4
  store ptr %19, ptr %21, align 4
  %22 = load i32, ptr %6, align 4
  %23 = load ptr, ptr %4, align 4
  %24 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %23, i32 0, i32 5
  store i32 %22, ptr %24, align 4
  %25 = load ptr, ptr %4, align 4
  %26 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %25, i32 0, i32 2
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0)
  %27 = load ptr, ptr %4, align 4
  %28 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %27, i32 0, i32 3
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0)
  %29 = load ptr, ptr %4, align 4
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 0
  call void @vatomic32_init(ptr noundef %30, i32 noundef 0)
  %31 = load ptr, ptr %4, align 4
  %32 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %31, i32 0, i32 1
  call void @vatomic32_init(ptr noundef %32, i32 noundef 0)
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @launch_threads(i32 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store i32 %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %6 = load i32, ptr %3, align 4
  %7 = mul i32 16, %6
  %8 = call noalias ptr @malloc(i32 noundef %7) #7
  store ptr %8, ptr %5, align 4
  %9 = load ptr, ptr %5, align 4
  %10 = load i32, ptr %3, align 4
  %11 = load ptr, ptr %4, align 4
  call void @create_threads(ptr noundef %9, i32 noundef %10, ptr noundef %11, i1 noundef zeroext true)
  %12 = load ptr, ptr %5, align 4
  %13 = load i32, ptr %3, align 4
  call void @await_threads(ptr noundef %12, i32 noundef %13)
  %14 = load ptr, ptr %5, align 4
  call void @free(ptr noundef %14) #8
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @bounded_mpmc_deq(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store ptr %1, ptr %5, align 4
  %8 = load ptr, ptr %4, align 4
  %9 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %8, i32 0, i32 2
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9)
  store i32 %10, ptr %6, align 4
  %11 = load i32, ptr %6, align 4
  %12 = add i32 %11, 1
  store i32 %12, ptr %7, align 4
  %13 = load i32, ptr %6, align 4
  %14 = load ptr, ptr %4, align 4
  %15 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %14, i32 0, i32 1
  %16 = call i32 @vatomic32_read_acq(ptr noundef %15)
  %17 = icmp eq i32 %13, %16
  br i1 %17, label %18, label %19

18:                                               ; preds = %2
  store i32 2, ptr %3, align 4
  br label %47

19:                                               ; preds = %2
  %20 = load ptr, ptr %4, align 4
  %21 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %20, i32 0, i32 2
  %22 = load i32, ptr %6, align 4
  %23 = load i32, ptr %7, align 4
  %24 = call i32 @vatomic32_cmpxchg_rel(ptr noundef %21, i32 noundef %22, i32 noundef %23)
  %25 = load i32, ptr %6, align 4
  %26 = icmp ne i32 %24, %25
  br i1 %26, label %27, label %28

27:                                               ; preds = %19
  store i32 3, ptr %3, align 4
  br label %47

28:                                               ; preds = %19
  %29 = load ptr, ptr %4, align 4
  %30 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %29, i32 0, i32 4
  %31 = load ptr, ptr %30, align 4
  %32 = load i32, ptr %6, align 4
  %33 = load ptr, ptr %4, align 4
  %34 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %33, i32 0, i32 5
  %35 = load i32, ptr %34, align 4
  %36 = urem i32 %32, %35
  %37 = getelementptr inbounds ptr, ptr %31, i32 %36
  %38 = load ptr, ptr %37, align 4
  %39 = load ptr, ptr %5, align 4
  store ptr %38, ptr %39, align 4
  %40 = load ptr, ptr %4, align 4
  %41 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %40, i32 0, i32 3
  %42 = load i32, ptr %6, align 4
  %43 = call i32 @vatomic32_await_eq_rlx(ptr noundef %41, i32 noundef %42)
  %44 = load ptr, ptr %4, align 4
  %45 = getelementptr inbounds %struct.bounded_mpmc_s, ptr %44, i32 0, i32 3
  %46 = load i32, ptr %7, align 4
  call void @vatomic32_write_rel(ptr noundef %45, i32 noundef %46)
  store i32 0, ptr %3, align 4
  br label %47

47:                                               ; preds = %28, %27, %18
  %48 = load i32, ptr %3, align 4
  ret i32 %48
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !srcloc !10
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !srcloc !11
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rel(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %9 = load i32, ptr %6, align 4
  %10 = load i32, ptr %5, align 4
  %11 = load ptr, ptr %4, align 4
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0
  %13 = call { i32, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #8, !srcloc !12
  %14 = extractvalue { i32, i32 } %13, 0
  %15 = extractvalue { i32, i32 } %13, 1
  store i32 %14, ptr %7, align 4
  store i32 %15, ptr %8, align 4
  %16 = load i32, ptr %7, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %7 = load i32, ptr %4, align 4
  store i32 %7, ptr %5, align 4
  store i32 0, ptr %6, align 4
  br label %8

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9)
  store i32 %10, ptr %6, align 4
  %11 = load i32, ptr %4, align 4
  %12 = icmp ne i32 %10, %11
  br i1 %12, label %13, label %15

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #8, !srcloc !13
  %14 = load i32, ptr %6, align 4
  store i32 %14, ptr %5, align 4
  br label %8, !llvm.loop !14

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #8, !srcloc !15
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 4
  %6 = load i32, ptr %4, align 4
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6)
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0
  call void asm sideeffect "dmb ish \0Astr $0, $1\0Admb ish \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #8, !srcloc !16
  ret void
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @create_threads(ptr noundef %0, i32 noundef %1, ptr noundef %2, i1 noundef zeroext %3) #0 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i8, align 1
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
  store i32 %1, ptr %6, align 4
  store ptr %2, ptr %7, align 4
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
  store i32 0, ptr %9, align 4
  store i32 0, ptr %9, align 4
  br label %11

11:                                               ; preds = %41, %4
  %12 = load i32, ptr %9, align 4
  %13 = load i32, ptr %6, align 4
  %14 = icmp ult i32 %12, %13
  br i1 %14, label %15, label %44

15:                                               ; preds = %11
  %16 = load i32, ptr %9, align 4
  %17 = load ptr, ptr %5, align 4
  %18 = load i32, ptr %9, align 4
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 %18
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1
  store i32 %16, ptr %20, align 4
  %21 = load ptr, ptr %7, align 4
  %22 = load ptr, ptr %5, align 4
  %23 = load i32, ptr %9, align 4
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 %23
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3
  store ptr %21, ptr %25, align 4
  %26 = load i8, ptr %8, align 1
  %27 = trunc i8 %26 to i1
  %28 = load ptr, ptr %5, align 4
  %29 = load i32, ptr %9, align 4
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i32 %29
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2
  %32 = zext i1 %27 to i8
  store i8 %32, ptr %31, align 4
  %33 = load ptr, ptr %5, align 4
  %34 = load i32, ptr %9, align 4
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i32 %34
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0
  %37 = load ptr, ptr %5, align 4
  %38 = load i32, ptr %9, align 4
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i32 %38
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #8
  br label %41

41:                                               ; preds = %15
  %42 = load i32, ptr %9, align 4
  %43 = add i32 %42, 1
  store i32 %43, ptr %9, align 4
  br label %11, !llvm.loop !17

44:                                               ; preds = %11
  call void @vatomic32_write(ptr noundef @g_go, i32 noundef 1)
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @await_threads(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  store i32 0, ptr %5, align 4
  store i32 0, ptr %5, align 4
  br label %6

6:                                                ; preds = %17, %2
  %7 = load i32, ptr %5, align 4
  %8 = load i32, ptr %4, align 4
  %9 = icmp ult i32 %7, %8
  br i1 %9, label %10, label %20

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 4
  %12 = load i32, ptr %5, align 4
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i32 %12
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0
  %15 = load i32, ptr %14, align 4
  %16 = call i32 @pthread_join(i32 noundef %15, ptr noundef null)
  br label %17

17:                                               ; preds = %10
  %18 = load i32, ptr %5, align 4
  %19 = add i32 %18, 1
  store i32 %19, ptr %5, align 4
  br label %6, !llvm.loop !18

20:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #1

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal ptr @common_run(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  store ptr %4, ptr %3, align 4
  %5 = load ptr, ptr %3, align 4
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2
  %7 = load i8, ptr %6, align 4
  %8 = trunc i8 %7 to i1
  br i1 %8, label %9, label %13

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 4
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1
  %12 = load i32, ptr %11, align 4
  call void @set_cpu_affinity(i32 noundef %12)
  br label %13

13:                                               ; preds = %9, %1
  br label %14

14:                                               ; preds = %17, %13
  %15 = call i32 @vatomic32_read(ptr noundef @g_go)
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %14
  br label %14, !llvm.loop !19

18:                                               ; preds = %14
  %19 = load ptr, ptr %3, align 4
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 3
  %21 = load ptr, ptr %20, align 4
  %22 = load ptr, ptr %3, align 4
  %23 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 0, i32 1
  %24 = load i32, ptr %23, align 4
  %25 = inttoptr i32 %24 to ptr
  %26 = call ptr %21(ptr noundef %25)
  ret ptr %26
}

; Function Attrs: noinline nounwind optnone
define internal void @set_cpu_affinity(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.cpu_set_t, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %8 = call i32 @get_nprocs() #8
  store i32 %8, ptr %3, align 4
  br label %9

9:                                                ; preds = %1
  call void @llvm.memset.p0.i32(ptr align 4 %4, i8 0, i32 128, i1 false)
  br label %10

10:                                               ; preds = %9
  %11 = load i32, ptr %2, align 4
  %12 = load i32, ptr %3, align 4
  %13 = urem i32 %11, %12
  store i32 %13, ptr %5, align 4
  %14 = load i32, ptr %5, align 4
  store i32 %14, ptr %6, align 4
  %15 = load i32, ptr %6, align 4
  %16 = udiv i32 %15, 8
  %17 = icmp ult i32 %16, 128
  br i1 %17, label %18, label %29

18:                                               ; preds = %10
  %19 = load i32, ptr %6, align 4
  %20 = urem i32 %19, 32
  %21 = shl i32 1, %20
  %22 = getelementptr inbounds %struct.cpu_set_t, ptr %4, i32 0, i32 0
  %23 = getelementptr inbounds [32 x i32], ptr %22, i32 0, i32 0
  %24 = load i32, ptr %6, align 4
  %25 = udiv i32 %24, 32
  %26 = getelementptr inbounds i32, ptr %23, i32 %25
  %27 = load i32, ptr %26, align 4
  %28 = or i32 %27, %21
  store i32 %28, ptr %26, align 4
  br label %30

29:                                               ; preds = %10
  br label %30

30:                                               ; preds = %29, %18
  %31 = phi i32 [ %28, %18 ], [ 0, %29 ]
  store i32 %31, ptr %7, align 4
  %32 = load i32, ptr %7, align 4
  %33 = call i32 @sched_setaffinity(i32 noundef 0, i32 noundef 128, ptr noundef %4) #8
  %34 = icmp slt i32 %33, 0
  br i1 %34, label %35, label %36

35:                                               ; preds = %30
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.11, i32 noundef 83, ptr noundef @__PRETTY_FUNCTION__.set_cpu_affinity) #6
  unreachable

36:                                               ; preds = %30
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !srcloc !20
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: nounwind
declare i32 @get_nprocs() #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i32(ptr nocapture writeonly, i8, i32, i1 immarg) #4

; Function Attrs: nounwind
declare i32 @sched_setaffinity(i32 noundef, i32 noundef, ptr noundef) #1

declare i32 @pthread_join(i32 noundef, ptr noundef) #5

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %7 = load i32, ptr %4, align 4
  store i32 %7, ptr %5, align 4
  store i32 0, ptr %6, align 4
  br label %8

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9)
  store i32 %10, ptr %6, align 4
  %11 = load i32, ptr %4, align 4
  %12 = icmp ne i32 %10, %11
  br i1 %12, label %13, label %15

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #8, !srcloc !21
  %14 = load i32, ptr %6, align 4
  store i32 %14, ptr %5, align 4
  br label %8, !llvm.loop !22

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4
  ret i32 %16
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #6 = { cold noreturn nounwind }
attributes #7 = { nounwind allocsize(0) }
attributes #8 = { nounwind }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 1, !"min_enum_size", i32 4}
!2 = !{i32 8, !"PIC Level", i32 2}
!3 = !{i32 7, !"PIE Level", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 2}
!5 = !{!"Debian clang version 19.1.7 (3+b1)"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
!10 = !{i64 649539, i64 649568}
!11 = !{i64 650032, i64 650061}
!12 = !{i64 668116, i64 668138, i64 668153, i64 668185, i64 668218, i64 668237, i64 668277, i64 668305, i64 668324, i64 668339}
!13 = !{i64 2148427999}
!14 = distinct !{!14, !7}
!15 = !{i64 653886, i64 653908, i64 653935}
!16 = !{i64 653404, i64 653426, i64 653453}
!17 = distinct !{!17, !7}
!18 = distinct !{!18, !7}
!19 = distinct !{!19, !7}
!20 = !{i64 649046, i64 649075}
!21 = !{i64 2148428084}
!22 = distinct !{!22, !7}
