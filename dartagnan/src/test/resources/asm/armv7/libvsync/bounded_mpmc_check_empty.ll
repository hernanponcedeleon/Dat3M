; ModuleID = '/opt/libvsync/test/queue/bounded_mpmc_check_empty.c'
source_filename = "/opt/libvsync/test/queue/bounded_mpmc_check_empty.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.bounded_mpmc_s = type { %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, %struct.vatomic32_s, ptr, i32 }
%struct.vatomic32_s = type { i32 }
%struct.xbo_s = type { i32, i32, i32, i32 }

@g_val = dso_local global [40 x i32] zeroinitializer, align 4
@g_queue = dso_local global %struct.bounded_mpmc_s zeroinitializer, align 4
@g_cs_x = dso_local global %struct.vatomic32_s zeroinitializer, align 4
@.str = private unnamed_addr constant [15 x i8] c"idx < (20 * 2)\00", align 1
@.str.1 = private unnamed_addr constant [52 x i8] c"/opt/libvsync/test/queue/bounded_mpmc_check_empty.c\00", align 1
@__PRETTY_FUNCTION__.reader = private unnamed_addr constant [21 x i8] c"void *reader(void *)\00", align 1
@g_ret = dso_local global [40 x i32] zeroinitializer, align 4
@.str.2 = private unnamed_addr constant [16 x i8] c"g_ret[idx] != 0\00", align 1
@g_buf = dso_local global [40 x ptr] zeroinitializer, align 4
@.str.3 = private unnamed_addr constant [18 x i8] c"found == (20 * 2)\00", align 1
@__PRETTY_FUNCTION__.main = private unnamed_addr constant [15 x i8] c"int main(void)\00", align 1
@.str.4 = private unnamed_addr constant [14 x i8] c"x == (20 * 2)\00", align 1
@.str.5 = private unnamed_addr constant [27 x i8] c"ret == QUEUE_BOUNDED_EMPTY\00", align 1
@.str.6 = private unnamed_addr constant [15 x i8] c"buffer is NULL\00", align 1
@.str.7 = private unnamed_addr constant [22 x i8] c"b && \22buffer is NULL\22\00", align 1
@.str.8 = private unnamed_addr constant [49 x i8] c"/opt/libvsync/include/vsync/queue/bounded_mpmc.h\00", align 1
@__PRETTY_FUNCTION__.bounded_mpmc_init = private unnamed_addr constant [61 x i8] c"void bounded_mpmc_init(bounded_mpmc_t *, void **, vuint32_t)\00", align 1
@.str.9 = private unnamed_addr constant [19 x i8] c"buffer with 0 size\00", align 1
@.str.10 = private unnamed_addr constant [31 x i8] c"s != 0 && \22buffer with 0 size\22\00", align 1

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
  %11 = icmp ult i32 %10, 20
  br i1 %11, label %12, label %34

12:                                               ; preds = %9
  %13 = load i32, ptr %3, align 4
  %14 = mul i32 %13, 20
  %15 = load i32, ptr %5, align 4
  %16 = add i32 %14, %15
  store i32 %16, ptr %6, align 4
  %17 = load i32, ptr %3, align 4
  %18 = mul i32 %17, 10
  %19 = load i32, ptr %5, align 4
  %20 = add i32 %18, %19
  %21 = add i32 %20, 1
  %22 = load i32, ptr %6, align 4
  %23 = getelementptr inbounds [40 x i32], ptr @g_val, i32 0, i32 %22
  store i32 %21, ptr %23, align 4
  br label %24

24:                                               ; preds = %29, %12
  %25 = load i32, ptr %6, align 4
  %26 = getelementptr inbounds [40 x i32], ptr @g_val, i32 0, i32 %25
  %27 = call i32 @bounded_mpmc_enq(ptr noundef @g_queue, ptr noundef %26)
  %28 = icmp ne i32 %27, 0
  br i1 %28, label %29, label %30

29:                                               ; preds = %24
  call void @verification_ignore()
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
define internal void @verification_ignore() #0 {
  ret void
}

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
define dso_local ptr @reader(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca %struct.xbo_s, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %7 = load ptr, ptr %2, align 4
  %8 = ptrtoint ptr %7 to i32
  store i32 %8, ptr %3, align 4
  br label %9

9:                                                ; preds = %1
  br label %10

10:                                               ; preds = %9
  %11 = load i32, ptr %3, align 4
  br label %12

12:                                               ; preds = %10
  br label %13

13:                                               ; preds = %12
  br label %14

14:                                               ; preds = %13
  br label %15

15:                                               ; preds = %14
  call void @xbo_init(ptr noundef %4, i32 noundef 0, i32 noundef 100, i32 noundef 2)
  br label %16

16:                                               ; preds = %39, %15
  store ptr null, ptr %5, align 4
  %17 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %5)
  %18 = icmp eq i32 %17, 0
  br i1 %18, label %19, label %37

19:                                               ; preds = %16
  %20 = call i32 @vatomic32_get_inc_rlx(ptr noundef @g_cs_x)
  store i32 %20, ptr %6, align 4
  %21 = load i32, ptr %6, align 4
  %22 = icmp ult i32 %21, 40
  br i1 %22, label %23, label %24

23:                                               ; preds = %19
  br label %25

24:                                               ; preds = %19
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 86, ptr noundef @__PRETTY_FUNCTION__.reader) #4
  unreachable

25:                                               ; preds = %23
  %26 = load ptr, ptr %5, align 4
  %27 = load i32, ptr %26, align 4
  %28 = load i32, ptr %6, align 4
  %29 = getelementptr inbounds [40 x i32], ptr @g_ret, i32 0, i32 %28
  store i32 %27, ptr %29, align 4
  %30 = load i32, ptr %6, align 4
  %31 = getelementptr inbounds [40 x i32], ptr @g_ret, i32 0, i32 %30
  %32 = load i32, ptr %31, align 4
  %33 = icmp ne i32 %32, 0
  br i1 %33, label %34, label %35

34:                                               ; preds = %25
  br label %36

35:                                               ; preds = %25
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 88, ptr noundef @__PRETTY_FUNCTION__.reader) #4
  unreachable

36:                                               ; preds = %34
  br label %38

37:                                               ; preds = %16
  call void @verification_ignore()
  br label %38

38:                                               ; preds = %37, %36
  call void @xbo_reset(ptr noundef %4)
  br label %39

39:                                               ; preds = %38
  %40 = call i32 @vatomic32_read_rlx(ptr noundef @g_cs_x)
  %41 = icmp ne i32 %40, 40
  br i1 %41, label %16, label %42, !llvm.loop !9

42:                                               ; preds = %39
  ret ptr null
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

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %3 = load ptr, ptr %2, align 4
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1)
  ret i32 %4
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !srcloc !10
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [4 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i32, align 4
  %10 = alloca ptr, align 4
  %11 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @bounded_mpmc_init(ptr noundef @g_queue, ptr noundef @g_buf, i32 noundef 40)
  store i32 0, ptr %3, align 4
  br label %12

12:                                               ; preds = %21, %0
  %13 = load i32, ptr %3, align 4
  %14 = icmp ult i32 %13, 2
  br i1 %14, label %15, label %24

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4
  %17 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %16
  %18 = load i32, ptr %3, align 4
  %19 = inttoptr i32 %18 to ptr
  %20 = call i32 @pthread_create(ptr noundef %17, ptr noundef null, ptr noundef @writer, ptr noundef %19) #5
  br label %21

21:                                               ; preds = %15
  %22 = load i32, ptr %3, align 4
  %23 = add i32 %22, 1
  store i32 %23, ptr %3, align 4
  br label %12, !llvm.loop !11

24:                                               ; preds = %12
  store i32 0, ptr %4, align 4
  br label %25

25:                                               ; preds = %35, %24
  %26 = load i32, ptr %4, align 4
  %27 = icmp ult i32 %26, 2
  br i1 %27, label %28, label %38

28:                                               ; preds = %25
  %29 = load i32, ptr %4, align 4
  %30 = add i32 2, %29
  %31 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %30
  %32 = load i32, ptr %4, align 4
  %33 = inttoptr i32 %32 to ptr
  %34 = call i32 @pthread_create(ptr noundef %31, ptr noundef null, ptr noundef @reader, ptr noundef %33) #5
  br label %35

35:                                               ; preds = %28
  %36 = load i32, ptr %4, align 4
  %37 = add i32 %36, 1
  store i32 %37, ptr %4, align 4
  br label %25, !llvm.loop !12

38:                                               ; preds = %25
  store i32 0, ptr %5, align 4
  br label %39

39:                                               ; preds = %47, %38
  %40 = load i32, ptr %5, align 4
  %41 = icmp ult i32 %40, 4
  br i1 %41, label %42, label %50

42:                                               ; preds = %39
  %43 = load i32, ptr %5, align 4
  %44 = getelementptr inbounds [4 x i32], ptr %2, i32 0, i32 %43
  %45 = load i32, ptr %44, align 4
  %46 = call i32 @pthread_join(i32 noundef %45, ptr noundef null)
  br label %47

47:                                               ; preds = %42
  %48 = load i32, ptr %5, align 4
  %49 = add i32 %48, 1
  store i32 %49, ptr %5, align 4
  br label %39, !llvm.loop !13

50:                                               ; preds = %39
  store i32 0, ptr %6, align 4
  store i32 0, ptr %7, align 4
  br label %51

51:                                               ; preds = %76, %50
  %52 = load i32, ptr %7, align 4
  %53 = icmp slt i32 %52, 40
  br i1 %53, label %54, label %79

54:                                               ; preds = %51
  store i32 0, ptr %8, align 4
  br label %55

55:                                               ; preds = %72, %54
  %56 = load i32, ptr %8, align 4
  %57 = icmp slt i32 %56, 40
  br i1 %57, label %58, label %75

58:                                               ; preds = %55
  %59 = load i32, ptr %7, align 4
  %60 = getelementptr inbounds [40 x i32], ptr @g_val, i32 0, i32 %59
  %61 = load i32, ptr %60, align 4
  %62 = load i32, ptr %8, align 4
  %63 = getelementptr inbounds [40 x i32], ptr @g_ret, i32 0, i32 %62
  %64 = load i32, ptr %63, align 4
  %65 = icmp eq i32 %61, %64
  br i1 %65, label %66, label %71

66:                                               ; preds = %58
  %67 = load i32, ptr %7, align 4
  %68 = getelementptr inbounds [40 x i32], ptr @g_val, i32 0, i32 %67
  store i32 16777215, ptr %68, align 4
  %69 = load i32, ptr %6, align 4
  %70 = add nsw i32 %69, 1
  store i32 %70, ptr %6, align 4
  br label %75

71:                                               ; preds = %58
  br label %72

72:                                               ; preds = %71
  %73 = load i32, ptr %8, align 4
  %74 = add nsw i32 %73, 1
  store i32 %74, ptr %8, align 4
  br label %55, !llvm.loop !14

75:                                               ; preds = %66, %55
  br label %76

76:                                               ; preds = %75
  %77 = load i32, ptr %7, align 4
  %78 = add nsw i32 %77, 1
  store i32 %78, ptr %7, align 4
  br label %51, !llvm.loop !15

79:                                               ; preds = %51
  %80 = load i32, ptr %6, align 4
  %81 = icmp eq i32 %80, 40
  br i1 %81, label %82, label %83

82:                                               ; preds = %79
  br label %84

83:                                               ; preds = %79
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 128, ptr noundef @__PRETTY_FUNCTION__.main) #4
  unreachable

84:                                               ; preds = %82
  %85 = call i32 @vatomic32_read(ptr noundef @g_cs_x)
  store i32 %85, ptr %9, align 4
  %86 = load i32, ptr %9, align 4
  %87 = icmp eq i32 %86, 40
  br i1 %87, label %88, label %89

88:                                               ; preds = %84
  br label %90

89:                                               ; preds = %84
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 130, ptr noundef @__PRETTY_FUNCTION__.main) #4
  unreachable

90:                                               ; preds = %88
  store ptr null, ptr %10, align 4
  %91 = call i32 @bounded_mpmc_deq(ptr noundef @g_queue, ptr noundef %10)
  store i32 %91, ptr %11, align 4
  %92 = load i32, ptr %11, align 4
  %93 = icmp eq i32 %92, 2
  br i1 %93, label %94, label %95

94:                                               ; preds = %90
  br label %96

95:                                               ; preds = %90
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 134, ptr noundef @__PRETTY_FUNCTION__.main) #4
  unreachable

96:                                               ; preds = %94
  br label %97

97:                                               ; preds = %96
  br label %98

98:                                               ; preds = %97
  %99 = load ptr, ptr %10, align 4
  br label %100

100:                                              ; preds = %98
  %101 = load i32, ptr %11, align 4
  br label %102

102:                                              ; preds = %100
  %103 = load i32, ptr %9, align 4
  br label %104

104:                                              ; preds = %102
  br label %105

105:                                              ; preds = %104
  br label %106

106:                                              ; preds = %105
  br label %107

107:                                              ; preds = %106
  br label %108

108:                                              ; preds = %107
  br label %109

109:                                              ; preds = %108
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
  call void @__assert_fail(ptr noundef @.str.7, ptr noundef @.str.8, i32 noundef 52, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4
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
  call void @__assert_fail(ptr noundef @.str.10, ptr noundef @.str.8, i32 noundef 53, ptr noundef @__PRETTY_FUNCTION__.bounded_mpmc_init) #4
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

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !srcloc !16
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !srcloc !17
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
  %13 = call { i32, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #5, !srcloc !18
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
  call void asm sideeffect "yield", "~{memory}"() #5, !srcloc !19
  %14 = load i32, ptr %6, align 4
  store i32 %14, ptr %5, align 4
  br label %8, !llvm.loop !20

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
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !srcloc !21
  ret void
}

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
  call void asm sideeffect "yield", "~{memory}"() #5, !srcloc !22
  %14 = load i32, ptr %6, align 4
  store i32 %14, ptr %5, align 4
  br label %8, !llvm.loop !23

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4
  ret i32 %16
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %8 = load i32, ptr %4, align 4
  %9 = load ptr, ptr %3, align 4
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0
  %11 = call { i32, i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Aadd $1, $0, $3\0Astrex $2, $1, $4\0Acmp $2, #0\0Abne 1b\0A \0A", "=&r,=&r,=&r,r,*Q,~{memory},~{cc}"(i32 %8, ptr elementtype(i32) %10) #5, !srcloc !24
  %12 = extractvalue { i32, i32, i32 } %11, 0
  %13 = extractvalue { i32, i32, i32 } %11, 1
  %14 = extractvalue { i32, i32, i32 } %11, 2
  store i32 %12, ptr %5, align 4
  store i32 %13, ptr %6, align 4
  store i32 %14, ptr %7, align 4
  %15 = load i32, ptr %5, align 4
  ret i32 %15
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
  call void asm sideeffect "dmb ish \0Astr $0, $1\0Admb ish \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !srcloc !25
  ret void
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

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
!10 = !{i64 651139, i64 651168}
!11 = distinct !{!11, !7}
!12 = distinct !{!12, !7}
!13 = distinct !{!13, !7}
!14 = distinct !{!14, !7}
!15 = distinct !{!15, !7}
!16 = !{i64 650153, i64 650182}
!17 = !{i64 650646, i64 650675}
!18 = !{i64 669223, i64 669245, i64 669260, i64 669292, i64 669325, i64 669344, i64 669384, i64 669412, i64 669431, i64 669446}
!19 = !{i64 2148429106}
!20 = distinct !{!20, !7}
!21 = !{i64 654993, i64 655015, i64 655042}
!22 = !{i64 2148429191}
!23 = distinct !{!23, !7}
!24 = !{i64 691110, i64 691125, i64 691140, i64 691172, i64 691211, i64 691251, i64 691278, i64 691297}
!25 = !{i64 654511, i64 654533, i64 654560}
