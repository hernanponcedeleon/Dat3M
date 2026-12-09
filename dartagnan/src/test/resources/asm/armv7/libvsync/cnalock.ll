; ModuleID = '/opt/libvsync/test/spinlock/cnalock.c'
source_filename = "/opt/libvsync/test/spinlock/cnalock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.cnalock_s = type { %struct.vatomicptr_s }
%struct.vatomicptr_s = type { ptr }
%struct.cna_node_s = type { %struct.vatomicptr_s, %struct.vatomicptr_s, %struct.vatomic32_s, [116 x i8] }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4
@g_cs_y = internal global i32 0, align 4
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (5 + 0 + 0)\00", align 1
@lock = dso_local global %struct.cnalock_s zeroinitializer, align 4
@nodes = dso_local global [5 x %struct.cna_node_s] zeroinitializer, align 128
@_cnalock_keep_lock_local.cnt = internal global i32 0, align 4

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 {
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 {
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 {
  %1 = load i32, ptr @g_cs_x, align 4
  %2 = add i32 %1, 1
  store i32 %2, ptr @g_cs_x, align 4
  %3 = load i32, ptr @g_cs_y, align 4
  %4 = add i32 %3, 1
  store i32 %4, ptr @g_cs_y, align 4
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 {
  %1 = load i32, ptr @g_cs_x, align 4
  %2 = load i32, ptr @g_cs_y, align 4
  %3 = icmp eq i32 %1, %2
  br i1 %3, label %4, label %5

4:                                                ; preds = %0
  br label %6

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4
  unreachable

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4
  %8 = icmp eq i32 %7, 5
  br i1 %8, label %9, label %10

9:                                                ; preds = %6
  br label %11

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4
  unreachable

11:                                               ; preds = %9
  ret void
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 {
  %1 = alloca i32, align 4
  %2 = alloca [5 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @init()
  store i32 0, ptr %3, align 4
  br label %5

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4
  %7 = icmp ult i32 %6, 5
  br i1 %7, label %8, label %17

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4
  %10 = getelementptr inbounds [5 x i32], ptr %2, i32 0, i32 %9
  %11 = load i32, ptr %3, align 4
  %12 = inttoptr i32 %11 to ptr
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5
  br label %14

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4
  %16 = add i32 %15, 1
  store i32 %16, ptr %3, align 4
  br label %5, !llvm.loop !6

17:                                               ; preds = %5
  call void @post()
  store i32 0, ptr %4, align 4
  br label %18

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4
  %20 = icmp ult i32 %19, 5
  br i1 %20, label %21, label %29

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4
  %23 = getelementptr inbounds [5 x i32], ptr %2, i32 0, i32 %22
  %24 = load i32, ptr %23, align 4
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null)
  br label %26

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4
  %28 = add i32 %27, 1
  store i32 %28, ptr %4, align 4
  br label %18, !llvm.loop !8

29:                                               ; preds = %18
  call void @check()
  call void @fini()
  ret i32 0
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %7 = load ptr, ptr %2, align 4
  %8 = ptrtoint ptr %7 to i32
  store i32 %8, ptr %3, align 4
  store i32 0, ptr %4, align 4
  br label %9

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4
  %11 = icmp eq i32 %10, 0
  br i1 %11, label %21, label %12

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4
  %14 = icmp eq i32 %13, 1
  br i1 %14, label %15, label %19

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4
  %17 = add i32 %16, 1
  %18 = icmp ult i32 %17, 1
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ]
  br label %21

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67

23:                                               ; preds = %21
  store i32 0, ptr %5, align 4
  br label %24

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4
  %26 = icmp eq i32 %25, 0
  br i1 %26, label %36, label %27

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4
  %29 = icmp eq i32 %28, 1
  br i1 %29, label %30, label %34

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4
  %32 = add i32 %31, 1
  %33 = icmp ult i32 %32, 1
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ]
  br label %36

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4
  call void @acquire(i32 noundef %39)
  call void @cs()
  br label %40

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4
  %42 = add nsw i32 %41, 1
  store i32 %42, ptr %5, align 4
  br label %24, !llvm.loop !9

43:                                               ; preds = %36
  store i32 0, ptr %6, align 4
  br label %44

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4
  %46 = icmp eq i32 %45, 0
  br i1 %46, label %56, label %47

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4
  %49 = icmp eq i32 %48, 1
  br i1 %49, label %50, label %54

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4
  %52 = add i32 %51, 1
  %53 = icmp ult i32 %52, 1
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ]
  br label %56

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4
  call void @release(i32 noundef %59)
  br label %60

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4
  %62 = add nsw i32 %61, 1
  store i32 %62, ptr %6, align 4
  br label %44, !llvm.loop !10

63:                                               ; preds = %56
  br label %64

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4
  %66 = add nsw i32 %65, 1
  store i32 %66, ptr %4, align 4
  br label %9, !llvm.loop !11

67:                                               ; preds = %21
  ret ptr null
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 {
  ret void
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = getelementptr inbounds [5 x %struct.cna_node_s], ptr @nodes, i32 0, i32 %3
  %5 = load i32, ptr %2, align 4
  %6 = icmp ult i32 %5, 2
  %7 = zext i1 %6 to i32
  call void @cnalock_acquire(ptr noundef @lock, ptr noundef %4, i32 noundef %7)
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @cnalock_acquire(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
  store ptr %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %8 = load ptr, ptr %5, align 4
  %9 = getelementptr inbounds %struct.cna_node_s, ptr %8, i32 0, i32 0
  call void @vatomicptr_write_rlx(ptr noundef %9, ptr noundef null)
  %10 = load ptr, ptr %5, align 4
  %11 = getelementptr inbounds %struct.cna_node_s, ptr %10, i32 0, i32 1
  call void @vatomicptr_write_rlx(ptr noundef %11, ptr noundef null)
  %12 = load ptr, ptr %5, align 4
  %13 = getelementptr inbounds %struct.cna_node_s, ptr %12, i32 0, i32 2
  call void @vatomic32_write_rlx(ptr noundef %13, i32 noundef -1)
  %14 = load ptr, ptr %4, align 4
  %15 = getelementptr inbounds %struct.cnalock_s, ptr %14, i32 0, i32 0
  %16 = load ptr, ptr %5, align 4
  %17 = call ptr @vatomicptr_xchg(ptr noundef %15, ptr noundef %16)
  store ptr %17, ptr %7, align 4
  %18 = load ptr, ptr %7, align 4
  %19 = icmp ne ptr %18, null
  br i1 %19, label %23, label %20

20:                                               ; preds = %3
  %21 = load ptr, ptr %5, align 4
  %22 = getelementptr inbounds %struct.cna_node_s, ptr %21, i32 0, i32 0
  call void @vatomicptr_write_rlx(ptr noundef %22, ptr noundef inttoptr (i32 1 to ptr))
  br label %33

23:                                               ; preds = %3
  %24 = load ptr, ptr %5, align 4
  %25 = getelementptr inbounds %struct.cna_node_s, ptr %24, i32 0, i32 2
  %26 = load i32, ptr %6, align 4
  call void @vatomic32_write_rlx(ptr noundef %25, i32 noundef %26)
  %27 = load ptr, ptr %7, align 4
  %28 = getelementptr inbounds %struct.cna_node_s, ptr %27, i32 0, i32 1
  %29 = load ptr, ptr %5, align 4
  call void @vatomicptr_write_rel(ptr noundef %28, ptr noundef %29)
  %30 = load ptr, ptr %5, align 4
  %31 = getelementptr inbounds %struct.cna_node_s, ptr %30, i32 0, i32 0
  %32 = call ptr @vatomicptr_await_neq_acq(ptr noundef %31, ptr noundef null)
  br label %33

33:                                               ; preds = %23, %20
  ret void
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
  %3 = load i32, ptr %2, align 4
  %4 = getelementptr inbounds [5 x %struct.cna_node_s], ptr @nodes, i32 0, i32 %3
  %5 = load i32, ptr %2, align 4
  %6 = icmp ult i32 %5, 2
  %7 = zext i1 %6 to i32
  call void @cnalock_release(ptr noundef @lock, ptr noundef %4, i32 noundef %7)
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @cnalock_release(ptr noundef %0, ptr noundef %1, i32 noundef %2) #0 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca ptr, align 4
  %10 = alloca ptr, align 4
  %11 = alloca ptr, align 4
  %12 = alloca ptr, align 4
  %13 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store ptr %1, ptr %5, align 4
  store i32 %2, ptr %6, align 4
  %14 = load ptr, ptr %5, align 4
  %15 = getelementptr inbounds %struct.cna_node_s, ptr %14, i32 0, i32 1
  %16 = call ptr @vatomicptr_read_acq(ptr noundef %15)
  store ptr %16, ptr %7, align 4
  %17 = load ptr, ptr %5, align 4
  %18 = getelementptr inbounds %struct.cna_node_s, ptr %17, i32 0, i32 0
  %19 = call ptr @vatomicptr_read_rlx(ptr noundef %18)
  store ptr %19, ptr %8, align 4
  %20 = load ptr, ptr %7, align 4
  %21 = icmp ne ptr %20, null
  br i1 %21, label %57, label %22

22:                                               ; preds = %3
  %23 = load ptr, ptr %8, align 4
  %24 = icmp eq ptr %23, inttoptr (i32 1 to ptr)
  br i1 %24, label %25, label %34

25:                                               ; preds = %22
  %26 = load ptr, ptr %4, align 4
  %27 = getelementptr inbounds %struct.cnalock_s, ptr %26, i32 0, i32 0
  %28 = load ptr, ptr %5, align 4
  %29 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %27, ptr noundef %28, ptr noundef null)
  %30 = load ptr, ptr %5, align 4
  %31 = icmp eq ptr %29, %30
  br i1 %31, label %32, label %33

32:                                               ; preds = %25
  br label %91

33:                                               ; preds = %25
  br label %53

34:                                               ; preds = %22
  %35 = load ptr, ptr %8, align 4
  store ptr %35, ptr %9, align 4
  %36 = load ptr, ptr %9, align 4
  %37 = getelementptr inbounds %struct.cna_node_s, ptr %36, i32 0, i32 1
  %38 = call ptr @vatomicptr_xchg_rlx(ptr noundef %37, ptr noundef null)
  store ptr %38, ptr %10, align 4
  %39 = load ptr, ptr %4, align 4
  %40 = getelementptr inbounds %struct.cnalock_s, ptr %39, i32 0, i32 0
  %41 = load ptr, ptr %5, align 4
  %42 = load ptr, ptr %9, align 4
  %43 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %40, ptr noundef %41, ptr noundef %42)
  %44 = load ptr, ptr %5, align 4
  %45 = icmp eq ptr %43, %44
  br i1 %45, label %46, label %49

46:                                               ; preds = %34
  %47 = load ptr, ptr %10, align 4
  %48 = getelementptr inbounds %struct.cna_node_s, ptr %47, i32 0, i32 0
  call void @vatomicptr_write_rel(ptr noundef %48, ptr noundef inttoptr (i32 1 to ptr))
  br label %91

49:                                               ; preds = %34
  %50 = load ptr, ptr %9, align 4
  %51 = getelementptr inbounds %struct.cna_node_s, ptr %50, i32 0, i32 1
  %52 = load ptr, ptr %10, align 4
  call void @vatomicptr_write_rlx(ptr noundef %51, ptr noundef %52)
  br label %53

53:                                               ; preds = %49, %33
  %54 = load ptr, ptr %5, align 4
  %55 = getelementptr inbounds %struct.cna_node_s, ptr %54, i32 0, i32 1
  %56 = call ptr @vatomicptr_await_neq_acq(ptr noundef %55, ptr noundef null)
  store ptr %56, ptr %7, align 4
  br label %57

57:                                               ; preds = %53, %3
  store ptr null, ptr %11, align 4
  store ptr inttoptr (i32 1 to ptr), ptr %12, align 4
  %58 = call i32 @_cnalock_keep_lock_local()
  store i32 %58, ptr %13, align 4
  %59 = load i32, ptr %13, align 4
  %60 = icmp ne i32 %59, 0
  br i1 %60, label %61, label %68

61:                                               ; preds = %57
  %62 = load ptr, ptr %5, align 4
  %63 = load i32, ptr %6, align 4
  %64 = call ptr @_cnalock_find_successor(ptr noundef %62, i32 noundef %63)
  store ptr %64, ptr %11, align 4
  %65 = load ptr, ptr %5, align 4
  %66 = getelementptr inbounds %struct.cna_node_s, ptr %65, i32 0, i32 0
  %67 = call ptr @vatomicptr_read_rlx(ptr noundef %66)
  store ptr %67, ptr %8, align 4
  br label %68

68:                                               ; preds = %61, %57
  %69 = load i32, ptr %13, align 4
  %70 = icmp ne i32 %69, 0
  br i1 %70, label %71, label %76

71:                                               ; preds = %68
  %72 = load ptr, ptr %11, align 4
  %73 = icmp ne ptr %72, null
  br i1 %73, label %74, label %76

74:                                               ; preds = %71
  %75 = load ptr, ptr %8, align 4
  store ptr %75, ptr %12, align 4
  br label %87

76:                                               ; preds = %71, %68
  %77 = load ptr, ptr %8, align 4
  %78 = icmp ugt ptr %77, inttoptr (i32 1 to ptr)
  br i1 %78, label %79, label %84

79:                                               ; preds = %76
  %80 = load ptr, ptr %8, align 4
  %81 = getelementptr inbounds %struct.cna_node_s, ptr %80, i32 0, i32 1
  %82 = load ptr, ptr %7, align 4
  %83 = call ptr @vatomicptr_xchg_rlx(ptr noundef %81, ptr noundef %82)
  store ptr %83, ptr %11, align 4
  br label %86

84:                                               ; preds = %76
  %85 = load ptr, ptr %7, align 4
  store ptr %85, ptr %11, align 4
  br label %86

86:                                               ; preds = %84, %79
  br label %87

87:                                               ; preds = %86, %74
  %88 = load ptr, ptr %11, align 4
  %89 = getelementptr inbounds %struct.cna_node_s, ptr %88, i32 0, i32 0
  %90 = load ptr, ptr %12, align 4
  call void @vatomicptr_write_rel(ptr noundef %89, ptr noundef %90)
  br label %91

91:                                               ; preds = %87, %46, %32
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %5 = load ptr, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !srcloc !12
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store i32 %1, ptr %4, align 4
  %5 = load i32, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !srcloc !13
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %7 = load ptr, ptr %4, align 4
  %8 = load ptr, ptr %3, align 4
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0
  %10 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $3\0Astrex $1, $2, $3\0Acmp $1, #0 \0Abne 1b\0Admb ish \0A", "=&r,=&r,r,*Q,~{memory},~{cc}"(ptr %7, ptr elementtype(ptr) %9) #5, !srcloc !14
  %11 = extractvalue { ptr, i32 } %10, 0
  %12 = extractvalue { ptr, i32 } %10, 1
  store ptr %11, ptr %5, align 4
  store i32 %12, ptr %6, align 4
  %13 = load ptr, ptr %5, align 4
  ret ptr %13
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %5 = load ptr, ptr %4, align 4
  %6 = load ptr, ptr %3, align 4
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !srcloc !15
  ret void
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_neq_acq(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  store ptr null, ptr %5, align 4
  br label %6

6:                                                ; preds = %12, %2
  %7 = load ptr, ptr %3, align 4
  %8 = call ptr @vatomicptr_read_acq(ptr noundef %7)
  store ptr %8, ptr %5, align 4
  %9 = load ptr, ptr %5, align 4
  %10 = load ptr, ptr %4, align 4
  %11 = icmp eq ptr %9, %10
  br i1 %11, label %12, label %13

12:                                               ; preds = %6
  call void asm sideeffect "yield", "~{memory}"() #5, !srcloc !16
  br label %6, !llvm.loop !17

13:                                               ; preds = %6
  %14 = load ptr, ptr %5, align 4
  ret ptr %14
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0
  %6 = call ptr asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !srcloc !18
  store ptr %6, ptr %3, align 4
  %7 = load ptr, ptr %3, align 4
  ret ptr %7
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0
  %6 = call ptr asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !srcloc !19
  store ptr %6, ptr %3, align 4
  %7 = load ptr, ptr %3, align 4
  ret ptr %7
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
  store ptr %1, ptr %5, align 4
  store ptr %2, ptr %6, align 4
  %9 = load ptr, ptr %6, align 4
  %10 = load ptr, ptr %5, align 4
  %11 = load ptr, ptr %4, align 4
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0
  %13 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !srcloc !20
  %14 = extractvalue { ptr, i32 } %13, 0
  %15 = extractvalue { ptr, i32 } %13, 1
  store ptr %14, ptr %7, align 4
  store i32 %15, ptr %8, align 4
  %16 = load ptr, ptr %7, align 4
  ret ptr %16
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg_rlx(ptr noundef %0, ptr noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
  store ptr %1, ptr %4, align 4
  %7 = load ptr, ptr %4, align 4
  %8 = load ptr, ptr %3, align 4
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0
  %10 = call { ptr, i32 } asm sideeffect " \0A1:\0Aldrex $0, $3\0Astrex $1, $2, $3\0Acmp $1, #0 \0Abne 1b\0A \0A", "=&r,=&r,r,*Q,~{memory},~{cc}"(ptr %7, ptr elementtype(ptr) %9) #5, !srcloc !21
  %11 = extractvalue { ptr, i32 } %10, 0
  %12 = extractvalue { ptr, i32 } %10, 1
  store ptr %11, ptr %5, align 4
  store i32 %12, ptr %6, align 4
  %13 = load ptr, ptr %5, align 4
  ret ptr %13
}

; Function Attrs: noinline nounwind optnone
define internal i32 @_cnalock_keep_lock_local() #0 {
  %1 = load i32, ptr @_cnalock_keep_lock_local.cnt, align 4
  %2 = add i32 %1, 1
  %3 = urem i32 %2, 16384
  store i32 %3, ptr @_cnalock_keep_lock_local.cnt, align 4
  ret i32 %3
}

; Function Attrs: noinline nounwind optnone
define internal ptr @_cnalock_find_successor(ptr noundef %0, i32 noundef %1) #0 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 4
  %7 = alloca i32, align 4
  %8 = alloca ptr, align 4
  %9 = alloca ptr, align 4
  %10 = alloca ptr, align 4
  %11 = alloca ptr, align 4
  %12 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
  store i32 %1, ptr %5, align 4
  %13 = load ptr, ptr %4, align 4
  %14 = getelementptr inbounds %struct.cna_node_s, ptr %13, i32 0, i32 1
  %15 = call ptr @vatomicptr_read_rlx(ptr noundef %14)
  store ptr %15, ptr %6, align 4
  %16 = load ptr, ptr %4, align 4
  %17 = getelementptr inbounds %struct.cna_node_s, ptr %16, i32 0, i32 2
  %18 = call i32 @vatomic32_read_rlx(ptr noundef %17)
  store i32 %18, ptr %7, align 4
  %19 = load i32, ptr %7, align 4
  %20 = icmp eq i32 %19, -1
  br i1 %20, label %21, label %23

21:                                               ; preds = %2
  %22 = load i32, ptr %5, align 4
  store i32 %22, ptr %7, align 4
  br label %23

23:                                               ; preds = %21, %2
  %24 = load ptr, ptr %6, align 4
  store ptr %24, ptr %8, align 4
  %25 = load ptr, ptr %6, align 4
  store ptr %25, ptr %9, align 4
  %26 = load ptr, ptr %6, align 4
  store ptr %26, ptr %10, align 4
  br label %27

27:                                               ; preds = %39, %23
  %28 = load ptr, ptr %10, align 4
  %29 = icmp ne ptr %28, null
  br i1 %29, label %30, label %36

30:                                               ; preds = %27
  %31 = load ptr, ptr %10, align 4
  %32 = getelementptr inbounds %struct.cna_node_s, ptr %31, i32 0, i32 2
  %33 = call i32 @vatomic32_read_rlx(ptr noundef %32)
  %34 = load i32, ptr %7, align 4
  %35 = icmp ne i32 %33, %34
  br label %36

36:                                               ; preds = %30, %27
  %37 = phi i1 [ false, %27 ], [ %35, %30 ]
  br i1 %37, label %38, label %44

38:                                               ; preds = %36
  br label %39

39:                                               ; preds = %38
  %40 = load ptr, ptr %10, align 4
  store ptr %40, ptr %9, align 4
  %41 = load ptr, ptr %10, align 4
  %42 = getelementptr inbounds %struct.cna_node_s, ptr %41, i32 0, i32 1
  %43 = call ptr @vatomicptr_read_acq(ptr noundef %42)
  store ptr %43, ptr %10, align 4
  br label %27, !llvm.loop !22

44:                                               ; preds = %36
  %45 = load ptr, ptr %10, align 4
  %46 = icmp ne ptr %45, null
  br i1 %46, label %48, label %47

47:                                               ; preds = %44
  store ptr null, ptr %3, align 4
  br label %74

48:                                               ; preds = %44
  %49 = load ptr, ptr %10, align 4
  %50 = load ptr, ptr %6, align 4
  %51 = icmp eq ptr %49, %50
  br i1 %51, label %52, label %54

52:                                               ; preds = %48
  %53 = load ptr, ptr %6, align 4
  store ptr %53, ptr %3, align 4
  br label %74

54:                                               ; preds = %48
  %55 = load ptr, ptr %4, align 4
  %56 = getelementptr inbounds %struct.cna_node_s, ptr %55, i32 0, i32 0
  %57 = call ptr @vatomicptr_read_rlx(ptr noundef %56)
  store ptr %57, ptr %11, align 4
  %58 = load ptr, ptr %11, align 4
  %59 = icmp ugt ptr %58, inttoptr (i32 1 to ptr)
  br i1 %59, label %60, label %66

60:                                               ; preds = %54
  %61 = load ptr, ptr %11, align 4
  %62 = getelementptr inbounds %struct.cna_node_s, ptr %61, i32 0, i32 1
  %63 = load ptr, ptr %8, align 4
  %64 = call ptr @vatomicptr_xchg_rlx(ptr noundef %62, ptr noundef %63)
  store ptr %64, ptr %12, align 4
  %65 = load ptr, ptr %12, align 4
  store ptr %65, ptr %8, align 4
  br label %66

66:                                               ; preds = %60, %54
  %67 = load ptr, ptr %9, align 4
  %68 = getelementptr inbounds %struct.cna_node_s, ptr %67, i32 0, i32 1
  %69 = load ptr, ptr %8, align 4
  call void @vatomicptr_write_rlx(ptr noundef %68, ptr noundef %69)
  %70 = load ptr, ptr %4, align 4
  %71 = getelementptr inbounds %struct.cna_node_s, ptr %70, i32 0, i32 0
  %72 = load ptr, ptr %9, align 4
  call void @vatomicptr_write_rlx(ptr noundef %71, ptr noundef %72)
  %73 = load ptr, ptr %10, align 4
  store ptr %73, ptr %3, align 4
  br label %74

74:                                               ; preds = %66, %52, %47
  %75 = load ptr, ptr %3, align 4
  ret ptr %75
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
  %4 = load ptr, ptr %2, align 4
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !srcloc !23
  store i32 %6, ptr %3, align 4
  %7 = load i32, ptr %3, align 4
  ret i32 %7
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
!10 = distinct !{!10, !7}
!11 = distinct !{!11, !7}
!12 = !{i64 403014, i64 403029, i64 403056}
!13 = !{i64 401602, i64 401617, i64 401644}
!14 = !{i64 408253, i64 408275, i64 408290, i64 408322, i64 408362, i64 408390, i64 408409}
!15 = !{i64 402538, i64 402560, i64 402587}
!16 = !{i64 2148174970}
!17 = distinct !{!17, !7}
!18 = !{i64 399697, i64 399726}
!19 = !{i64 400188, i64 400217}
!20 = !{i64 418467, i64 418489, i64 418504, i64 418536, i64 418569, i64 418588, i64 418628, i64 418656, i64 418675, i64 418690}
!21 = !{i64 410288, i64 410303, i64 410318, i64 410350, i64 410390, i64 410418, i64 410437}
!22 = distinct !{!22, !7}
!23 = !{i64 397273, i64 397302}
