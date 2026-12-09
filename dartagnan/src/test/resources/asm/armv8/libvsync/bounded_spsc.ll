; ModuleID = '/opt/libvsync/test/queue/bounded_spsc.c'
source_filename = "/opt/libvsync/test/queue/bounded_spsc.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.bounded_spsc_t = type { ptr, %struct.vatomic32_s, %struct.vatomic32_s, i32 }
%struct.vatomic32_s = type { i32 }
%struct.point_s = type { i32, i32 }
%struct.run_info_t = type { i64, i64, i8, ptr }
%struct.cpu_set_t = type { [16 x i64] }

@g_points = dso_local global [3 x ptr] zeroinitializer, align 8
@g_queue = dso_local global %struct.bounded_spsc_t zeroinitializer, align 8
@.str = private unnamed_addr constant [21 x i8] c"point->x == point->y\00", align 1
@.str.1 = private unnamed_addr constant [40 x i8] c"/opt/libvsync/test/queue/bounded_spsc.c\00", align 1
@__PRETTY_FUNCTION__.run = private unnamed_addr constant [18 x i8] c"void *run(void *)\00", align 1
@.str.2 = private unnamed_addr constant [14 x i8] c"point->x == 1\00", align 1
@.str.3 = private unnamed_addr constant [21 x i8] c"0 && \22dequeued NULL\22\00", align 1
@g_buf = dso_local global [2 x ptr] zeroinitializer, align 8
@.str.4 = private unnamed_addr constant [25 x i8] c"0 && \22allocation failed\22\00", align 1
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4
@.str.5 = private unnamed_addr constant [10 x i8] c"q == NULL\00", align 1
@.str.6 = private unnamed_addr constant [17 x i8] c"q && \22q == NULL\22\00", align 1
@.str.7 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_spsc.h\00", align 1
@__PRETTY_FUNCTION__.bounded_spsc_enq = private unnamed_addr constant [57 x i8] c"bounded_ret_t bounded_spsc_enq(bounded_spsc_t *, void *)\00", align 1
@.str.8 = private unnamed_addr constant [10 x i8] c"v == NULL\00", align 1
@.str.9 = private unnamed_addr constant [17 x i8] c"v && \22v == NULL\22\00", align 1
@__PRETTY_FUNCTION__.bounded_spsc_deq = private unnamed_addr constant [58 x i8] c"bounded_ret_t bounded_spsc_deq(bounded_spsc_t *, void **)\00", align 1
@.str.10 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1
@.str.11 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1
@__PRETTY_FUNCTION__.bounded_spsc_init = private unnamed_addr constant [61 x i8] c"void bounded_spsc_init(bounded_spsc_t *, void **, vuint32_t)\00", align 1
@.str.12 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1
@.str.13 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1
@g_go = internal global %struct.vatomic32_s zeroinitializer, align 4
@.str.14 = private unnamed_addr constant [30 x i8] c"0 && \22failed to set affinity\22\00", align 1
@.str.15 = private unnamed_addr constant [50 x i8] c"/opt/libvsync/test/include/test/thread_launcher.h\00", align 1
@__PRETTY_FUNCTION__.set_cpu_affinity = private unnamed_addr constant [31 x i8] c"void set_cpu_affinity(vsize_t)\00", align 1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local ptr @run(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 8
  %8 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %9 = load ptr, ptr %2, align 8
  %10 = ptrtoint ptr %9 to i64
  store i64 %10, ptr %3, align 8
  %11 = load i64, ptr %3, align 8
  %12 = icmp eq i64 %11, 0
  br i1 %12, label %13, label %35

13:                                               ; preds = %1
  store i64 0, ptr %4, align 8
  br label %14

14:                                               ; preds = %31, %13
  %15 = load i64, ptr %4, align 8
  %16 = icmp ult i64 %15, 3
  br i1 %16, label %17, label %34

17:                                               ; preds = %14
  %18 = load i64, ptr %4, align 8
  %19 = getelementptr inbounds [3 x ptr], ptr @g_points, i64 0, i64 %18
  %20 = load ptr, ptr %19, align 8
  store ptr %20, ptr %5, align 8
  %21 = load ptr, ptr %5, align 8
  %22 = getelementptr inbounds %struct.point_s, ptr %21, i32 0, i32 0
  store i32 1, ptr %22, align 4
  %23 = load ptr, ptr %5, align 8
  %24 = getelementptr inbounds %struct.point_s, ptr %23, i32 0, i32 1
  store i32 1, ptr %24, align 4
  br label %25

25:                                               ; preds = %29, %17
  %26 = load ptr, ptr %5, align 8
  %27 = call i32 @bounded_spsc_enq(ptr noundef @g_queue, ptr noundef %26)
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %25
  br label %25, !llvm.loop !6

30:                                               ; preds = %25
  br label %31

31:                                               ; preds = %30
  %32 = load i64, ptr %4, align 8
  %33 = add i64 %32, 1
  store i64 %33, ptr %4, align 8
  br label %14, !llvm.loop !8

34:                                               ; preds = %14
  br label %73

35:                                               ; preds = %1
  store i32 0, ptr %6, align 4
  br label %36

36:                                               ; preds = %69, %35
  %37 = load i32, ptr %6, align 4
  %38 = icmp slt i32 %37, 3
  br i1 %38, label %39, label %72

39:                                               ; preds = %36
  store ptr null, ptr %7, align 8
  br label %40

40:                                               ; preds = %43, %39
  %41 = call i32 @bounded_spsc_deq(ptr noundef @g_queue, ptr noundef %7)
  %42 = icmp ne i32 %41, 0
  br i1 %42, label %43, label %44

43:                                               ; preds = %40
  br label %40, !llvm.loop !9

44:                                               ; preds = %40
  %45 = load ptr, ptr %7, align 8
  store ptr %45, ptr %8, align 8
  %46 = load ptr, ptr %8, align 8
  %47 = icmp ne ptr %46, null
  br i1 %47, label %48, label %67

48:                                               ; preds = %44
  %49 = load ptr, ptr %8, align 8
  %50 = getelementptr inbounds %struct.point_s, ptr %49, i32 0, i32 0
  %51 = load i32, ptr %50, align 4
  %52 = load ptr, ptr %8, align 8
  %53 = getelementptr inbounds %struct.point_s, ptr %52, i32 0, i32 1
  %54 = load i32, ptr %53, align 4
  %55 = icmp eq i32 %51, %54
  br i1 %55, label %56, label %57

56:                                               ; preds = %48
  br label %58

57:                                               ; preds = %48
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 49, ptr noundef @__PRETTY_FUNCTION__.run) #6
  unreachable

58:                                               ; preds = %56
  %59 = load ptr, ptr %8, align 8
  %60 = getelementptr inbounds %struct.point_s, ptr %59, i32 0, i32 0
  %61 = load i32, ptr %60, align 4
  %62 = icmp eq i32 %61, 1
  br i1 %62, label %63, label %64

63:                                               ; preds = %58
  br label %65

64:                                               ; preds = %58
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 50, ptr noundef @__PRETTY_FUNCTION__.run) #6
  unreachable

65:                                               ; preds = %63
  %66 = load ptr, ptr %8, align 8
  call void @free(ptr noundef %66) #7
  br label %68

67:                                               ; preds = %44
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.run) #6
  unreachable

68:                                               ; preds = %65
  br label %69

69:                                               ; preds = %68
  %70 = load i32, ptr %6, align 4
  %71 = add nsw i32 %70, 1
  store i32 %71, ptr %6, align 4
  br label %36, !llvm.loop !10

72:                                               ; preds = %36
  br label %73

73:                                               ; preds = %72, %34
  ret ptr null
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_spsc_enq(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %12

10:                                               ; preds = %2
  br i1 true, label %11, label %12

11:                                               ; preds = %10
  br label %13

12:                                               ; preds = %10, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 66, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_enq) #6
  unreachable

13:                                               ; preds = %11
  %14 = load ptr, ptr %5, align 8
  %15 = icmp ne ptr %14, null
  br i1 %15, label %16, label %18

16:                                               ; preds = %13
  br i1 true, label %17, label %18

17:                                               ; preds = %16
  br label %19

18:                                               ; preds = %16, %13
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 67, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_enq) #6
  unreachable

19:                                               ; preds = %17
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 2
  %22 = call i32 @vatomic32_read_rlx(ptr noundef %21)
  store i32 %22, ptr %6, align 4
  %23 = load ptr, ptr %4, align 8
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 1
  %25 = call i32 @vatomic32_read_rlx(ptr noundef %24)
  store i32 %25, ptr %7, align 4
  %26 = load i32, ptr %6, align 4
  %27 = load i32, ptr %7, align 4
  %28 = sub i32 %26, %27
  %29 = load ptr, ptr %4, align 8
  %30 = getelementptr inbounds %struct.bounded_spsc_t, ptr %29, i32 0, i32 3
  %31 = load i32, ptr %30, align 8
  %32 = icmp eq i32 %28, %31
  br i1 %32, label %33, label %34

33:                                               ; preds = %19
  store i32 1, ptr %3, align 4
  br label %50

34:                                               ; preds = %19
  %35 = load ptr, ptr %5, align 8
  %36 = load ptr, ptr %4, align 8
  %37 = getelementptr inbounds %struct.bounded_spsc_t, ptr %36, i32 0, i32 0
  %38 = load ptr, ptr %37, align 8
  %39 = load i32, ptr %6, align 4
  %40 = load ptr, ptr %4, align 8
  %41 = getelementptr inbounds %struct.bounded_spsc_t, ptr %40, i32 0, i32 3
  %42 = load i32, ptr %41, align 8
  %43 = urem i32 %39, %42
  %44 = zext i32 %43 to i64
  %45 = getelementptr inbounds ptr, ptr %38, i64 %44
  store ptr %35, ptr %45, align 8
  %46 = load ptr, ptr %4, align 8
  %47 = getelementptr inbounds %struct.bounded_spsc_t, ptr %46, i32 0, i32 2
  %48 = load i32, ptr %6, align 4
  %49 = add i32 %48, 1
  call void @vatomic32_write_rel(ptr noundef %47, i32 noundef %49)
  store i32 0, ptr %3, align 4
  br label %50

50:                                               ; preds = %34, %33
  %51 = load i32, ptr %3, align 4
  ret i32 %51
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @bounded_spsc_deq(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  %8 = load ptr, ptr %4, align 8
  %9 = icmp ne ptr %8, null
  br i1 %9, label %10, label %12

10:                                               ; preds = %2
  br i1 true, label %11, label %12

11:                                               ; preds = %10
  br label %13

12:                                               ; preds = %10, %2
  call void @__assert_fail(ptr noundef @.str.6, ptr noundef @.str.7, i32 noundef 94, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_deq) #6
  unreachable

13:                                               ; preds = %11
  %14 = load ptr, ptr %5, align 8
  %15 = icmp ne ptr %14, null
  br i1 %15, label %16, label %18

16:                                               ; preds = %13
  br i1 true, label %17, label %18

17:                                               ; preds = %16
  br label %19

18:                                               ; preds = %16, %13
  call void @__assert_fail(ptr noundef @.str.9, ptr noundef @.str.7, i32 noundef 95, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_deq) #6
  unreachable

19:                                               ; preds = %17
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 1
  %22 = call i32 @vatomic32_read_rlx(ptr noundef %21)
  store i32 %22, ptr %6, align 4
  %23 = load ptr, ptr %4, align 8
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 2
  %25 = call i32 @vatomic32_read_acq(ptr noundef %24)
  store i32 %25, ptr %7, align 4
  %26 = load i32, ptr %7, align 4
  %27 = load i32, ptr %6, align 4
  %28 = sub i32 %26, %27
  %29 = icmp eq i32 %28, 0
  br i1 %29, label %30, label %31

30:                                               ; preds = %19
  store i32 2, ptr %3, align 4
  br label %48

31:                                               ; preds = %19
  %32 = load ptr, ptr %4, align 8
  %33 = getelementptr inbounds %struct.bounded_spsc_t, ptr %32, i32 0, i32 0
  %34 = load ptr, ptr %33, align 8
  %35 = load i32, ptr %6, align 4
  %36 = load ptr, ptr %4, align 8
  %37 = getelementptr inbounds %struct.bounded_spsc_t, ptr %36, i32 0, i32 3
  %38 = load i32, ptr %37, align 8
  %39 = urem i32 %35, %38
  %40 = zext i32 %39 to i64
  %41 = getelementptr inbounds ptr, ptr %34, i64 %40
  %42 = load ptr, ptr %41, align 8
  %43 = load ptr, ptr %5, align 8
  store ptr %42, ptr %43, align 8
  %44 = load ptr, ptr %4, align 8
  %45 = getelementptr inbounds %struct.bounded_spsc_t, ptr %44, i32 0, i32 1
  %46 = load i32, ptr %6, align 4
  %47 = add i32 %46, 1
  call void @vatomic32_write_rel(ptr noundef %45, i32 noundef %47)
  store i32 0, ptr %3, align 4
  br label %48

48:                                               ; preds = %31, %30
  %49 = load i32, ptr %3, align 4
  ret i32 %49
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: nounwind
declare void @free(ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca i64, align 8
  store i32 0, ptr %1, align 4
  call void @bounded_spsc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 2)
  store i64 0, ptr %2, align 8
  br label %3

3:                                                ; preds = %16, %0
  %4 = load i64, ptr %2, align 8
  %5 = icmp ult i64 %4, 3
  br i1 %5, label %6, label %19

6:                                                ; preds = %3
  %7 = call noalias ptr @malloc(i64 noundef 8) #8
  %8 = load i64, ptr %2, align 8
  %9 = getelementptr inbounds [3 x ptr], ptr @g_points, i64 0, i64 %8
  store ptr %7, ptr %9, align 8
  %10 = load i64, ptr %2, align 8
  %11 = getelementptr inbounds [3 x ptr], ptr @g_points, i64 0, i64 %10
  %12 = load ptr, ptr %11, align 8
  %13 = icmp eq ptr %12, null
  br i1 %13, label %14, label %15

14:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 67, ptr noundef @__PRETTY_FUNCTION__.main) #6
  unreachable

15:                                               ; preds = %6
  br label %16

16:                                               ; preds = %15
  %17 = load i64, ptr %2, align 8
  %18 = add i64 %17, 1
  store i64 %18, ptr %2, align 8
  br label %3, !llvm.loop !11

19:                                               ; preds = %3
  call void @launch_threads(i64 noundef 2, ptr noundef @run)
  ret i32 0
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @bounded_spsc_init(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
  store ptr %1, ptr %5, align 8
  store i32 %2, ptr %6, align 4
  %7 = load ptr, ptr %5, align 8
  %8 = icmp ne ptr %7, null
  br i1 %8, label %9, label %11

9:                                                ; preds = %3
  br i1 true, label %10, label %11

10:                                               ; preds = %9
  br label %12

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.11, ptr noundef @.str.7, i32 noundef 45, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_init) #6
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
  call void @__assert_fail(ptr noundef @.str.13, ptr noundef @.str.7, i32 noundef 46, ptr noundef @__PRETTY_FUNCTION__.bounded_spsc_init) #6
  unreachable

18:                                               ; preds = %16
  %19 = load ptr, ptr %5, align 8
  %20 = load ptr, ptr %4, align 8
  %21 = getelementptr inbounds %struct.bounded_spsc_t, ptr %20, i32 0, i32 0
  store ptr %19, ptr %21, align 8
  %22 = load i32, ptr %6, align 4
  %23 = load ptr, ptr %4, align 8
  %24 = getelementptr inbounds %struct.bounded_spsc_t, ptr %23, i32 0, i32 3
  store i32 %22, ptr %24, align 8
  %25 = load ptr, ptr %4, align 8
  %26 = getelementptr inbounds %struct.bounded_spsc_t, ptr %25, i32 0, i32 1
  call void @vatomic32_init(ptr noundef %26, i32 noundef 0)
  %27 = load ptr, ptr %4, align 8
  %28 = getelementptr inbounds %struct.bounded_spsc_t, ptr %27, i32 0, i32 2
  call void @vatomic32_init(ptr noundef %28, i32 noundef 0)
  ret void
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i64 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal void @launch_threads(i64 noundef %0, ptr noundef %1) #0 {
  %3 = alloca i64, align 8
  %4 = alloca ptr, align 8
  %5 = alloca ptr, align 8
  store i64 %0, ptr %3, align 8
  store ptr %1, ptr %4, align 8
  %6 = load i64, ptr %3, align 8
  %7 = mul i64 32, %6
  %8 = call noalias ptr @malloc(i64 noundef %7) #8
  store ptr %8, ptr %5, align 8
  %9 = load ptr, ptr %5, align 8
  %10 = load i64, ptr %3, align 8
  %11 = load ptr, ptr %4, align 8
  call void @create_threads(ptr noundef %9, i64 noundef %10, ptr noundef %11, i1 noundef true)
  %12 = load ptr, ptr %5, align 8
  %13 = load i64, ptr %3, align 8
  call void @await_threads(ptr noundef %12, i64 noundef %13)
  %14 = load ptr, ptr %5, align 8
  call void @free(ptr noundef %14) #7
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #7, !srcloc !12
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #7, !srcloc !13
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #7, !srcloc !14
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_init(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load ptr, ptr %3, align 8
  %6 = load i32, ptr %4, align 4
  call void @vatomic32_write(ptr noundef %5, i32 noundef %6)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 8
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0
  call void asm sideeffect "stlr ${0:w}, $1", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #7, !srcloc !15
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @create_threads(ptr noundef %0, i64 noundef %1, ptr noundef %2, i1 noundef %3) #0 {
  %5 = alloca ptr, align 8
  %6 = alloca i64, align 8
  %7 = alloca ptr, align 8
  %8 = alloca i8, align 1
  %9 = alloca i64, align 8
  store ptr %0, ptr %5, align 8
  store i64 %1, ptr %6, align 8
  store ptr %2, ptr %7, align 8
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
  store i64 0, ptr %9, align 8
  store i64 0, ptr %9, align 8
  br label %11

11:                                               ; preds = %41, %4
  %12 = load i64, ptr %9, align 8
  %13 = load i64, ptr %6, align 8
  %14 = icmp ult i64 %12, %13
  br i1 %14, label %15, label %44

15:                                               ; preds = %11
  %16 = load i64, ptr %9, align 8
  %17 = load ptr, ptr %5, align 8
  %18 = load i64, ptr %9, align 8
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i64 %18
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1
  store i64 %16, ptr %20, align 8
  %21 = load ptr, ptr %7, align 8
  %22 = load ptr, ptr %5, align 8
  %23 = load i64, ptr %9, align 8
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i64 %23
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3
  store ptr %21, ptr %25, align 8
  %26 = load i8, ptr %8, align 1
  %27 = trunc i8 %26 to i1
  %28 = load ptr, ptr %5, align 8
  %29 = load i64, ptr %9, align 8
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i64 %29
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2
  %32 = zext i1 %27 to i8
  store i8 %32, ptr %31, align 8
  %33 = load ptr, ptr %5, align 8
  %34 = load i64, ptr %9, align 8
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i64 %34
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0
  %37 = load ptr, ptr %5, align 8
  %38 = load i64, ptr %9, align 8
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i64 %38
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #7
  br label %41

41:                                               ; preds = %15
  %42 = load i64, ptr %9, align 8
  %43 = add i64 %42, 1
  store i64 %43, ptr %9, align 8
  br label %11, !llvm.loop !16

44:                                               ; preds = %11
  call void @vatomic32_write(ptr noundef @g_go, i32 noundef 1)
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @await_threads(ptr noundef %0, i64 noundef %1) #0 {
  %3 = alloca ptr, align 8
  %4 = alloca i64, align 8
  %5 = alloca i64, align 8
  store ptr %0, ptr %3, align 8
  store i64 %1, ptr %4, align 8
  store i64 0, ptr %5, align 8
  store i64 0, ptr %5, align 8
  br label %6

6:                                                ; preds = %17, %2
  %7 = load i64, ptr %5, align 8
  %8 = load i64, ptr %4, align 8
  %9 = icmp ult i64 %7, %8
  br i1 %9, label %10, label %20

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 8
  %12 = load i64, ptr %5, align 8
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i64 %12
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0
  %15 = load i64, ptr %14, align 8
  %16 = call i32 @pthread_join(i64 noundef %15, ptr noundef null)
  br label %17

17:                                               ; preds = %10
  %18 = load i64, ptr %5, align 8
  %19 = add i64 %18, 1
  store i64 %19, ptr %5, align 8
  br label %6, !llvm.loop !17

20:                                               ; preds = %6
  ret void
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @common_run(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  store ptr %4, ptr %3, align 8
  %5 = load ptr, ptr %3, align 8
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2
  %7 = load i8, ptr %6, align 8
  %8 = trunc i8 %7 to i1
  br i1 %8, label %9, label %13

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 8
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1
  %12 = load i64, ptr %11, align 8
  call void @set_cpu_affinity(i64 noundef %12)
  br label %13

13:                                               ; preds = %9, %1
  br label %14

14:                                               ; preds = %17, %13
  %15 = call i32 @vatomic32_read(ptr noundef @g_go)
  %16 = icmp eq i32 %15, 0
  br i1 %16, label %17, label %18

17:                                               ; preds = %14
  br label %14, !llvm.loop !18

18:                                               ; preds = %14
  %19 = load ptr, ptr %3, align 8
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 3
  %21 = load ptr, ptr %20, align 8
  %22 = load ptr, ptr %3, align 8
  %23 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 0, i32 1
  %24 = load i64, ptr %23, align 8
  %25 = inttoptr i64 %24 to ptr
  %26 = call ptr %21(ptr noundef %25)
  ret ptr %26
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @set_cpu_affinity(i64 noundef %0) #0 {
  %2 = alloca i64, align 8
  %3 = alloca i32, align 4
  %4 = alloca %struct.cpu_set_t, align 8
  %5 = alloca i64, align 8
  %6 = alloca i64, align 8
  %7 = alloca i64, align 8
  store i64 %0, ptr %2, align 8
  %8 = call i32 @get_nprocs() #7
  store i32 %8, ptr %3, align 4
  br label %9

9:                                                ; preds = %1
  call void @llvm.memset.p0.i64(ptr align 8 %4, i8 0, i64 128, i1 false)
  br label %10

10:                                               ; preds = %9
  %11 = load i64, ptr %2, align 8
  %12 = load i32, ptr %3, align 4
  %13 = zext i32 %12 to i64
  %14 = urem i64 %11, %13
  store i64 %14, ptr %5, align 8
  %15 = load i64, ptr %5, align 8
  store i64 %15, ptr %6, align 8
  %16 = load i64, ptr %6, align 8
  %17 = udiv i64 %16, 8
  %18 = icmp ult i64 %17, 128
  br i1 %18, label %19, label %30

19:                                               ; preds = %10
  %20 = load i64, ptr %6, align 8
  %21 = urem i64 %20, 64
  %22 = shl i64 1, %21
  %23 = getelementptr inbounds %struct.cpu_set_t, ptr %4, i32 0, i32 0
  %24 = getelementptr inbounds [16 x i64], ptr %23, i64 0, i64 0
  %25 = load i64, ptr %6, align 8
  %26 = udiv i64 %25, 64
  %27 = getelementptr inbounds i64, ptr %24, i64 %26
  %28 = load i64, ptr %27, align 8
  %29 = or i64 %28, %22
  store i64 %29, ptr %27, align 8
  br label %31

30:                                               ; preds = %10
  br label %31

31:                                               ; preds = %30, %19
  %32 = phi i64 [ %29, %19 ], [ 0, %30 ]
  store i64 %32, ptr %7, align 8
  %33 = load i64, ptr %7, align 8
  %34 = call i32 @sched_setaffinity(i32 noundef 0, i64 noundef 128, ptr noundef %4) #7
  %35 = icmp slt i32 %34, 0
  br i1 %35, label %36, label %37

36:                                               ; preds = %31
  call void @__assert_fail(ptr noundef @.str.14, ptr noundef @.str.15, i32 noundef 83, ptr noundef @__PRETTY_FUNCTION__.set_cpu_affinity) #6
  unreachable

37:                                               ; preds = %31
  ret void
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read(ptr noundef %0) #0 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
  %4 = load ptr, ptr %2, align 8
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldar ${0:w}, $1", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #7, !srcloc !19
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: nounwind
declare i32 @get_nprocs() #2

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr nocapture writeonly, i8, i64, i1 immarg) #4

; Function Attrs: nounwind
declare i32 @sched_setaffinity(i32 noundef, i64 noundef, ptr noundef) #2

declare i32 @pthread_join(i64 noundef, ptr noundef) #5

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { nounwind allocsize(0) "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { nocallback nofree nounwind willreturn memory(argmem: write) }
attributes #5 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #6 = { cold noreturn nounwind }
attributes #7 = { nounwind }
attributes #8 = { nounwind allocsize(0) }

!llvm.module.flags = !{!0, !1, !2, !3, !4}
!llvm.ident = !{!5}

!0 = !{i32 1, !"wchar_size", i32 4}
!1 = !{i32 8, !"PIC Level", i32 2}
!2 = !{i32 7, !"PIE Level", i32 2}
!3 = !{i32 7, !"uwtable", i32 2}
!4 = !{i32 7, !"frame-pointer", i32 1}
!5 = !{!"Debian clang version 19.1.7 (3+b1)"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.mustprogress"}
!8 = distinct !{!8, !7}
!9 = distinct !{!9, !7}
!10 = distinct !{!10, !7}
!11 = distinct !{!11, !7}
!12 = !{i64 757237}
!13 = !{i64 761151}
!14 = !{i64 756735}
!15 = !{i64 760681}
!16 = distinct !{!16, !7}
!17 = distinct !{!17, !7}
!18 = distinct !{!18, !7}
!19 = !{i64 756233}
