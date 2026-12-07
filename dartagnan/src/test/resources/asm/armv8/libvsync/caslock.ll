; ModuleID = '/opt/libvsync/test/spinlock/caslock.c'
source_filename = "/opt/libvsync/test/spinlock/caslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.caslock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !52
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !25
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !30
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !34
@lock = dso_local global %struct.caslock_s zeroinitializer, align 4, !dbg !39

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @init() #0 !dbg !62 {
  ret void, !dbg !65
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @post() #0 !dbg !66 {
  ret void, !dbg !67
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @fini() #0 !dbg !68 {
  ret void, !dbg !69
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @cs() #0 !dbg !70 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !71
  %2 = add i32 %1, 1, !dbg !71
  store i32 %2, ptr @g_cs_x, align 4, !dbg !71
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !72
  %4 = add i32 %3, 1, !dbg !72
  store i32 %4, ptr @g_cs_y, align 4, !dbg !72
  ret void, !dbg !73
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @check() #0 !dbg !74 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !75
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !75
  %3 = icmp eq i32 %1, %2, !dbg !75
  br i1 %3, label %4, label %5, !dbg !78

4:                                                ; preds = %0
  br label %6, !dbg !78

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !75
  unreachable, !dbg !75

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !79
  %8 = icmp eq i32 %7, 4, !dbg !79
  br i1 %8, label %9, label %10, !dbg !82

9:                                                ; preds = %6
  br label %11, !dbg !82

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !79
  unreachable, !dbg !79

11:                                               ; preds = %9
  ret void, !dbg !83
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone uwtable
define dso_local i32 @main() #0 !dbg !84 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i64], align 8
  %3 = alloca i64, align 8
  %4 = alloca i64, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !89, !DIExpression(), !95)
  call void @init(), !dbg !96
  call void @verification_loop_bound(i32 noundef 4), !dbg !97
    #dbg_declare(ptr %3, !98, !DIExpression(), !100)
  store i64 0, ptr %3, align 8, !dbg !100
  br label %5, !dbg !101

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !102
  %7 = icmp ult i64 %6, 3, !dbg !104
  br i1 %7, label %8, label %17, !dbg !105

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !106
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !108
  %11 = load i64, ptr %3, align 8, !dbg !109
  %12 = inttoptr i64 %11 to ptr, !dbg !110
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !111
  br label %14, !dbg !112

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !113
  %16 = add i64 %15, 1, !dbg !113
  store i64 %16, ptr %3, align 8, !dbg !113
  br label %5, !dbg !114, !llvm.loop !115

17:                                               ; preds = %5
  call void @post(), !dbg !118
  call void @verification_loop_bound(i32 noundef 4), !dbg !119
    #dbg_declare(ptr %4, !120, !DIExpression(), !122)
  store i64 0, ptr %4, align 8, !dbg !122
  br label %18, !dbg !123

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !124
  %20 = icmp ult i64 %19, 3, !dbg !126
  br i1 %20, label %21, label %29, !dbg !127

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !128
  %23 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %22, !dbg !130
  %24 = load i64, ptr %23, align 8, !dbg !130
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !131
  br label %26, !dbg !132

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !133
  %28 = add i64 %27, 1, !dbg !133
  store i64 %28, ptr %4, align 8, !dbg !133
  br label %18, !dbg !134, !llvm.loop !135

29:                                               ; preds = %18
  call void @check(), !dbg !137
  call void @fini(), !dbg !138
  ret i32 0, !dbg !139
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !140 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !144, !DIExpression(), !145)
  %3 = load i32, ptr %2, align 4, !dbg !146
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !147
  ret void, !dbg !148
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !149 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !152, !DIExpression(), !153)
    #dbg_declare(ptr %3, !154, !DIExpression(), !155)
  %7 = load ptr, ptr %2, align 8, !dbg !156
  %8 = ptrtoint ptr %7 to i64, !dbg !157
  %9 = trunc i64 %8 to i32, !dbg !157
  store i32 %9, ptr %3, align 4, !dbg !155
  call void @verification_loop_bound(i32 noundef 3), !dbg !158
    #dbg_declare(ptr %4, !159, !DIExpression(), !161)
  store i32 0, ptr %4, align 4, !dbg !161
  br label %10, !dbg !162

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !163
  %12 = icmp eq i32 %11, 0, !dbg !165
  br i1 %12, label %22, label %13, !dbg !166

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !167
  %15 = icmp eq i32 %14, 1, !dbg !167
  br i1 %15, label %16, label %20, !dbg !167

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !167
  %18 = add i32 %17, 1, !dbg !167
  %19 = icmp ult i32 %18, 2, !dbg !167
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !168
  br label %22, !dbg !166

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !169

24:                                               ; preds = %22
  call void @verification_loop_bound(i32 noundef 2), !dbg !170
    #dbg_declare(ptr %5, !172, !DIExpression(), !174)
  store i32 0, ptr %5, align 4, !dbg !174
  br label %25, !dbg !175

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !176
  %27 = icmp eq i32 %26, 0, !dbg !178
  br i1 %27, label %37, label %28, !dbg !179

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !180
  %30 = icmp eq i32 %29, 1, !dbg !180
  br i1 %30, label %31, label %35, !dbg !180

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !180
  %33 = add i32 %32, 1, !dbg !180
  %34 = icmp ult i32 %33, 1, !dbg !180
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !181
  br label %37, !dbg !179

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !182

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !183
  call void @acquire(i32 noundef %40), !dbg !185
  call void @cs(), !dbg !186
  br label %41, !dbg !187

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !188
  %43 = add nsw i32 %42, 1, !dbg !188
  store i32 %43, ptr %5, align 4, !dbg !188
  br label %25, !dbg !189, !llvm.loop !190

44:                                               ; preds = %37
  call void @verification_loop_bound(i32 noundef 2), !dbg !192
    #dbg_declare(ptr %6, !193, !DIExpression(), !195)
  store i32 0, ptr %6, align 4, !dbg !195
  br label %45, !dbg !196

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !197
  %47 = icmp eq i32 %46, 0, !dbg !199
  br i1 %47, label %57, label %48, !dbg !200

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !201
  %50 = icmp eq i32 %49, 1, !dbg !201
  br i1 %50, label %51, label %55, !dbg !201

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !201
  %53 = add i32 %52, 1, !dbg !201
  %54 = icmp ult i32 %53, 1, !dbg !201
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !202
  br label %57, !dbg !200

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !203

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !204
  call void @release(i32 noundef %60), !dbg !206
  br label %61, !dbg !207

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !208
  %63 = add nsw i32 %62, 1, !dbg !208
  store i32 %63, ptr %6, align 4, !dbg !208
  br label %45, !dbg !209, !llvm.loop !210

64:                                               ; preds = %57
  br label %65, !dbg !212

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !213
  %67 = add nsw i32 %66, 1, !dbg !213
  store i32 %67, ptr %4, align 4, !dbg !213
  br label %10, !dbg !214, !llvm.loop !215

68:                                               ; preds = %22
  ret ptr null, !dbg !217
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !218 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !219, !DIExpression(), !220)
  %3 = load i32, ptr %2, align 4, !dbg !221
  %4 = icmp eq i32 %3, 2, !dbg !223
  br i1 %4, label %5, label %16, !dbg !224

5:                                                ; preds = %1
  call void @verification_loop_begin(), !dbg !225
  br label %6, !dbg !225

6:                                                ; preds = %14, %5
  call void @verification_spin_start(), !dbg !228
  %7 = call i1 @caslock_tryacquire(ptr noundef @lock), !dbg !228
  br i1 %7, label %9, label %8, !dbg !228

8:                                                ; preds = %6
  br label %10, !dbg !228

9:                                                ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !228
  br label %10, !dbg !228

10:                                               ; preds = %9, %8
  %11 = phi i32 [ 1, %8 ], [ 0, %9 ], !dbg !228
  %12 = icmp ne i32 %11, 0, !dbg !225
  br i1 %12, label %13, label %15, !dbg !225

13:                                               ; preds = %10
  br label %14, !dbg !230

14:                                               ; preds = %13
  call void @verification_spin_end(i32 noundef 0), !dbg !228
  br label %6, !dbg !228, !llvm.loop !232

15:                                               ; preds = %10
  br label %17, !dbg !234

16:                                               ; preds = %1
  call void @caslock_acquire(ptr noundef @lock), !dbg !235
  br label %17

17:                                               ; preds = %16, %15
  ret void, !dbg !237
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_loop_begin() #0 !dbg !238 {
  ret void, !dbg !239
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_start() #0 !dbg !240 {
  ret void, !dbg !241
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @caslock_tryacquire(ptr noundef %0) #0 !dbg !242 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !248, !DIExpression(), !249)
  %3 = load ptr, ptr %2, align 8, !dbg !250
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !251
  %5 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !252
  %6 = icmp eq i32 %5, 0, !dbg !253
  ret i1 %6, !dbg !254
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !255 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !258, !DIExpression(), !259)
  ret void, !dbg !260
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @caslock_acquire(ptr noundef %0) #0 !dbg !261 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !264, !DIExpression(), !265)
  %3 = load ptr, ptr %2, align 8, !dbg !266
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !267
  %5 = call i32 @vatomic32_await_eq_set_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !268
  ret void, !dbg !269
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !270 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !271, !DIExpression(), !272)
  br label %3, !dbg !273

3:                                                ; preds = %1
  br label %4, !dbg !274

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !276
  br label %6, !dbg !276

6:                                                ; preds = %4
  br label %7, !dbg !278

7:                                                ; preds = %6
  br label %8, !dbg !276

8:                                                ; preds = %7
  br label %9, !dbg !274

9:                                                ; preds = %8
  call void @caslock_release(ptr noundef @lock), !dbg !280
  ret void, !dbg !281
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @caslock_release(ptr noundef %0) #0 !dbg !282 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !283, !DIExpression(), !284)
  %3 = load ptr, ptr %2, align 8, !dbg !285
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !286
  call void @vatomic32_write_rel(ptr noundef %4, i32 noundef 0), !dbg !287
  ret void, !dbg !288
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !289 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !294, !DIExpression(), !295)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !296, !DIExpression(), !297)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !298, !DIExpression(), !299)
    #dbg_declare(ptr %7, !300, !DIExpression(), !301)
  %10 = load i32, ptr %5, align 4, !dbg !302
  store i32 %10, ptr %7, align 4, !dbg !301
  call void asm sideeffect "", "~{memory}"() #5, !dbg !303, !srcloc !304
  %11 = load ptr, ptr %4, align 8, !dbg !305
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !306
  %13 = load i32, ptr %6, align 4, !dbg !307
  store i32 %13, ptr %8, align 4, !dbg !308
  %14 = load i32, ptr %7, align 4, !dbg !308
  %15 = load i32, ptr %8, align 4, !dbg !308
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !308
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !308
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !308
  br i1 %18, label %20, label %19, !dbg !308

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !308
  br label %20, !dbg !308

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !308
  store i8 %21, ptr %9, align 1, !dbg !308
  %22 = load i8, ptr %9, align 1, !dbg !308
  %23 = trunc i8 %22 to i1, !dbg !308
  call void asm sideeffect "", "~{memory}"() #5, !dbg !309, !srcloc !310
  %24 = load i32, ptr %7, align 4, !dbg !311
  ret i32 %24, !dbg !312
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_set_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !313 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !315, !DIExpression(), !316)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !317, !DIExpression(), !318)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !319, !DIExpression(), !320)
  br label %7, !dbg !321

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 8, !dbg !322
  %9 = load i32, ptr %5, align 4, !dbg !324
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !325
  br label %11, !dbg !326

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 8, !dbg !327
  %13 = load i32, ptr %5, align 4, !dbg !328
  %14 = load i32, ptr %6, align 4, !dbg !329
  %15 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !330
  %16 = load i32, ptr %5, align 4, !dbg !331
  %17 = icmp ne i32 %15, %16, !dbg !332
  br i1 %17, label %7, label %18, !dbg !326, !llvm.loop !333

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !335
  ret i32 %19, !dbg !336
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !337 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !340, !DIExpression(), !341)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !342, !DIExpression(), !343)
    #dbg_declare(ptr %5, !344, !DIExpression(), !345)
  %7 = load i32, ptr %4, align 4, !dbg !346
  store i32 %7, ptr %5, align 4, !dbg !345
    #dbg_declare(ptr %6, !347, !DIExpression(), !348)
  store i32 0, ptr %6, align 4, !dbg !348
  call void @verification_loop_begin(), !dbg !349
  br label %8, !dbg !349

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !351
  %9 = load ptr, ptr %3, align 8, !dbg !351
  %10 = call i32 @vatomic32_read_rlx(ptr noundef %9), !dbg !351
  store i32 %10, ptr %6, align 4, !dbg !351
  %11 = load i32, ptr %4, align 4, !dbg !351
  %12 = icmp ne i32 %10, %11, !dbg !351
  br i1 %12, label %13, label %14, !dbg !351

13:                                               ; preds = %8
  br label %15, !dbg !351

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !351
  br label %15, !dbg !351

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !351
  %17 = icmp ne i32 %16, 0, !dbg !349
  br i1 %17, label %18, label %23, !dbg !349

18:                                               ; preds = %15
  br label %19, !dbg !353

19:                                               ; preds = %18
  br label %20, !dbg !355

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !357
  store i32 %21, ptr %5, align 4, !dbg !358
  br label %22, !dbg !359

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !351
  br label %8, !dbg !351, !llvm.loop !360

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !362
  ret i32 %24, !dbg !363
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !364 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !367, !DIExpression(), !368)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !369, !srcloc !370
    #dbg_declare(ptr %3, !371, !DIExpression(), !372)
  %5 = load ptr, ptr %2, align 8, !dbg !373
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !374
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !375
  store i32 %7, ptr %4, align 4, !dbg !375
  %8 = load i32, ptr %4, align 4, !dbg !375
  store i32 %8, ptr %3, align 4, !dbg !372
  call void asm sideeffect "", "~{memory}"() #5, !dbg !376, !srcloc !377
  %9 = load i32, ptr %3, align 4, !dbg !378
  ret i32 %9, !dbg !379
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !380 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !383, !DIExpression(), !384)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !385, !DIExpression(), !386)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !387, !srcloc !388
  %6 = load ptr, ptr %3, align 8, !dbg !389
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !390
  %8 = load i32, ptr %4, align 4, !dbg !391
  store i32 %8, ptr %5, align 4, !dbg !392
  %9 = load i32, ptr %5, align 4, !dbg !392
  store atomic i32 %9, ptr %7 release, align 4, !dbg !392
  call void asm sideeffect "", "~{memory}"() #5, !dbg !393, !srcloc !394
  ret void, !dbg !395
}

attributes #0 = { noinline nounwind optnone uwtable "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #2 = { nounwind "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #3 = { "frame-pointer"="non-leaf" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+fp-armv8,+neon,+v8a,-fmv" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!54, !55, !56, !57, !58, !59, !60}
!llvm.ident = !{!61}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 88, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/caslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "12f3289716b2d1838257e28a9922f792")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !12)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !13, line: 26, baseType: !14)
!13 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !15, line: 42, baseType: !16)
!15 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!16 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!17 = !{!18, !25, !30, !34, !39, !0, !52}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 100, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d689a6987f72148dad99548d545cde0a")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 136, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 17)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 100, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 368, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 46)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 100, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 136, elements: !23)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !20, line: 101, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 176, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 22)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !41, line: 11, type: !42, isLocal: false, isDefinition: true)
!41 = !DIFile(filename: "libvsync/test/spinlock/caslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "12f3289716b2d1838257e28a9922f792")
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "caslock_t", file: !43, line: 22, baseType: !44)
!43 = !DIFile(filename: "libvsync/include/vsync/spinlock/caslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9bdc916cb4c7f37ddf64021d12109a8a")
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "caslock_s", file: !43, line: 20, size: 32, elements: !45)
!45 = !{!46}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !44, file: !43, line: 21, baseType: !47, size: 32, align: 32)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !48, line: 35, baseType: !49)
!48 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !48, line: 33, size: 32, align: 32, elements: !50)
!50 = !{!51}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !49, file: !48, line: 34, baseType: !11, size: 32)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 89, type: !11, isLocal: true, isDefinition: true)
!54 = !{i32 7, !"Dwarf Version", i32 5}
!55 = !{i32 2, !"Debug Info Version", i32 3}
!56 = !{i32 1, !"wchar_size", i32 4}
!57 = !{i32 8, !"PIC Level", i32 2}
!58 = !{i32 7, !"PIE Level", i32 2}
!59 = !{i32 7, !"uwtable", i32 2}
!60 = !{i32 7, !"frame-pointer", i32 1}
!61 = !{!"Debian clang version 19.1.7 (3+b1)"}
!62 = distinct !DISubprogram(name: "init", scope: !20, file: !20, line: 56, type: !63, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!63 = !DISubroutineType(types: !64)
!64 = !{null}
!65 = !DILocation(line: 58, column: 1, scope: !62)
!66 = distinct !DISubprogram(name: "post", scope: !20, file: !20, line: 65, type: !63, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!67 = !DILocation(line: 67, column: 1, scope: !66)
!68 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 74, type: !63, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!69 = !DILocation(line: 76, column: 1, scope: !68)
!70 = distinct !DISubprogram(name: "cs", scope: !20, file: !20, line: 92, type: !63, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!71 = !DILocation(line: 94, column: 11, scope: !70)
!72 = !DILocation(line: 95, column: 11, scope: !70)
!73 = !DILocation(line: 96, column: 1, scope: !70)
!74 = distinct !DISubprogram(name: "check", scope: !20, file: !20, line: 98, type: !63, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!75 = !DILocation(line: 100, column: 5, scope: !76)
!76 = distinct !DILexicalBlock(scope: !77, file: !20, line: 100, column: 5)
!77 = distinct !DILexicalBlock(scope: !74, file: !20, line: 100, column: 5)
!78 = !DILocation(line: 100, column: 5, scope: !77)
!79 = !DILocation(line: 101, column: 5, scope: !80)
!80 = distinct !DILexicalBlock(scope: !81, file: !20, line: 101, column: 5)
!81 = distinct !DILexicalBlock(scope: !74, file: !20, line: 101, column: 5)
!82 = !DILocation(line: 101, column: 5, scope: !81)
!83 = !DILocation(line: 102, column: 1, scope: !74)
!84 = distinct !DISubprogram(name: "main", scope: !20, file: !20, line: 137, type: !85, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!85 = !DISubroutineType(types: !86)
!86 = !{!87}
!87 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!88 = !{}
!89 = !DILocalVariable(name: "t", scope: !84, file: !20, line: 139, type: !90)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 192, elements: !93)
!91 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !92, line: 27, baseType: !10)
!92 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!93 = !{!94}
!94 = !DISubrange(count: 3)
!95 = !DILocation(line: 139, column: 15, scope: !84)
!96 = !DILocation(line: 147, column: 5, scope: !84)
!97 = !DILocation(line: 149, column: 5, scope: !84)
!98 = !DILocalVariable(name: "i", scope: !99, file: !20, line: 150, type: !6)
!99 = distinct !DILexicalBlock(scope: !84, file: !20, line: 150, column: 5)
!100 = !DILocation(line: 150, column: 21, scope: !99)
!101 = !DILocation(line: 150, column: 10, scope: !99)
!102 = !DILocation(line: 150, column: 28, scope: !103)
!103 = distinct !DILexicalBlock(scope: !99, file: !20, line: 150, column: 5)
!104 = !DILocation(line: 150, column: 30, scope: !103)
!105 = !DILocation(line: 150, column: 5, scope: !99)
!106 = !DILocation(line: 151, column: 33, scope: !107)
!107 = distinct !DILexicalBlock(scope: !103, file: !20, line: 150, column: 47)
!108 = !DILocation(line: 151, column: 31, scope: !107)
!109 = !DILocation(line: 151, column: 53, scope: !107)
!110 = !DILocation(line: 151, column: 45, scope: !107)
!111 = !DILocation(line: 151, column: 15, scope: !107)
!112 = !DILocation(line: 152, column: 5, scope: !107)
!113 = !DILocation(line: 150, column: 43, scope: !103)
!114 = !DILocation(line: 150, column: 5, scope: !103)
!115 = distinct !{!115, !105, !116, !117}
!116 = !DILocation(line: 152, column: 5, scope: !99)
!117 = !{!"llvm.loop.mustprogress"}
!118 = !DILocation(line: 154, column: 5, scope: !84)
!119 = !DILocation(line: 156, column: 5, scope: !84)
!120 = !DILocalVariable(name: "i", scope: !121, file: !20, line: 157, type: !6)
!121 = distinct !DILexicalBlock(scope: !84, file: !20, line: 157, column: 5)
!122 = !DILocation(line: 157, column: 21, scope: !121)
!123 = !DILocation(line: 157, column: 10, scope: !121)
!124 = !DILocation(line: 157, column: 28, scope: !125)
!125 = distinct !DILexicalBlock(scope: !121, file: !20, line: 157, column: 5)
!126 = !DILocation(line: 157, column: 30, scope: !125)
!127 = !DILocation(line: 157, column: 5, scope: !121)
!128 = !DILocation(line: 158, column: 30, scope: !129)
!129 = distinct !DILexicalBlock(scope: !125, file: !20, line: 157, column: 47)
!130 = !DILocation(line: 158, column: 28, scope: !129)
!131 = !DILocation(line: 158, column: 15, scope: !129)
!132 = !DILocation(line: 159, column: 5, scope: !129)
!133 = !DILocation(line: 157, column: 43, scope: !125)
!134 = !DILocation(line: 157, column: 5, scope: !125)
!135 = distinct !{!135, !127, !136, !117}
!136 = !DILocation(line: 159, column: 5, scope: !121)
!137 = !DILocation(line: 166, column: 5, scope: !84)
!138 = !DILocation(line: 167, column: 5, scope: !84)
!139 = !DILocation(line: 169, column: 5, scope: !84)
!140 = distinct !DISubprogram(name: "verification_loop_bound", scope: !141, file: !141, line: 79, type: !142, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!141 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!142 = !DISubroutineType(types: !143)
!143 = !{null, !11}
!144 = !DILocalVariable(name: "bound", arg: 1, scope: !140, file: !141, line: 79, type: !11)
!145 = !DILocation(line: 79, column: 35, scope: !140)
!146 = !DILocation(line: 81, column: 27, scope: !140)
!147 = !DILocation(line: 81, column: 5, scope: !140)
!148 = !DILocation(line: 82, column: 1, scope: !140)
!149 = distinct !DISubprogram(name: "run", scope: !20, file: !20, line: 112, type: !150, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!150 = !DISubroutineType(types: !151)
!151 = !{!5, !5}
!152 = !DILocalVariable(name: "arg", arg: 1, scope: !149, file: !20, line: 112, type: !5)
!153 = !DILocation(line: 112, column: 11, scope: !149)
!154 = !DILocalVariable(name: "tid", scope: !149, file: !20, line: 114, type: !11)
!155 = !DILocation(line: 114, column: 15, scope: !149)
!156 = !DILocation(line: 114, column: 33, scope: !149)
!157 = !DILocation(line: 114, column: 21, scope: !149)
!158 = !DILocation(line: 118, column: 5, scope: !149)
!159 = !DILocalVariable(name: "i", scope: !160, file: !20, line: 119, type: !87)
!160 = distinct !DILexicalBlock(scope: !149, file: !20, line: 119, column: 5)
!161 = !DILocation(line: 119, column: 14, scope: !160)
!162 = !DILocation(line: 119, column: 10, scope: !160)
!163 = !DILocation(line: 119, column: 21, scope: !164)
!164 = distinct !DILexicalBlock(scope: !160, file: !20, line: 119, column: 5)
!165 = !DILocation(line: 119, column: 23, scope: !164)
!166 = !DILocation(line: 119, column: 28, scope: !164)
!167 = !DILocation(line: 119, column: 31, scope: !164)
!168 = !DILocation(line: 0, scope: !164)
!169 = !DILocation(line: 119, column: 5, scope: !160)
!170 = !DILocation(line: 123, column: 9, scope: !171)
!171 = distinct !DILexicalBlock(scope: !164, file: !20, line: 119, column: 63)
!172 = !DILocalVariable(name: "j", scope: !173, file: !20, line: 124, type: !87)
!173 = distinct !DILexicalBlock(scope: !171, file: !20, line: 124, column: 9)
!174 = !DILocation(line: 124, column: 18, scope: !173)
!175 = !DILocation(line: 124, column: 14, scope: !173)
!176 = !DILocation(line: 124, column: 25, scope: !177)
!177 = distinct !DILexicalBlock(scope: !173, file: !20, line: 124, column: 9)
!178 = !DILocation(line: 124, column: 27, scope: !177)
!179 = !DILocation(line: 124, column: 32, scope: !177)
!180 = !DILocation(line: 124, column: 35, scope: !177)
!181 = !DILocation(line: 0, scope: !177)
!182 = !DILocation(line: 124, column: 9, scope: !173)
!183 = !DILocation(line: 125, column: 21, scope: !184)
!184 = distinct !DILexicalBlock(scope: !177, file: !20, line: 124, column: 67)
!185 = !DILocation(line: 125, column: 13, scope: !184)
!186 = !DILocation(line: 126, column: 13, scope: !184)
!187 = !DILocation(line: 127, column: 9, scope: !184)
!188 = !DILocation(line: 124, column: 63, scope: !177)
!189 = !DILocation(line: 124, column: 9, scope: !177)
!190 = distinct !{!190, !182, !191, !117}
!191 = !DILocation(line: 127, column: 9, scope: !173)
!192 = !DILocation(line: 128, column: 9, scope: !171)
!193 = !DILocalVariable(name: "j", scope: !194, file: !20, line: 129, type: !87)
!194 = distinct !DILexicalBlock(scope: !171, file: !20, line: 129, column: 9)
!195 = !DILocation(line: 129, column: 18, scope: !194)
!196 = !DILocation(line: 129, column: 14, scope: !194)
!197 = !DILocation(line: 129, column: 25, scope: !198)
!198 = distinct !DILexicalBlock(scope: !194, file: !20, line: 129, column: 9)
!199 = !DILocation(line: 129, column: 27, scope: !198)
!200 = !DILocation(line: 129, column: 32, scope: !198)
!201 = !DILocation(line: 129, column: 35, scope: !198)
!202 = !DILocation(line: 0, scope: !198)
!203 = !DILocation(line: 129, column: 9, scope: !194)
!204 = !DILocation(line: 130, column: 21, scope: !205)
!205 = distinct !DILexicalBlock(scope: !198, file: !20, line: 129, column: 67)
!206 = !DILocation(line: 130, column: 13, scope: !205)
!207 = !DILocation(line: 131, column: 9, scope: !205)
!208 = !DILocation(line: 129, column: 63, scope: !198)
!209 = !DILocation(line: 129, column: 9, scope: !198)
!210 = distinct !{!210, !203, !211, !117}
!211 = !DILocation(line: 131, column: 9, scope: !194)
!212 = !DILocation(line: 132, column: 5, scope: !171)
!213 = !DILocation(line: 119, column: 59, scope: !164)
!214 = !DILocation(line: 119, column: 5, scope: !164)
!215 = distinct !{!215, !169, !216, !117}
!216 = !DILocation(line: 132, column: 5, scope: !160)
!217 = !DILocation(line: 133, column: 5, scope: !149)
!218 = distinct !DISubprogram(name: "acquire", scope: !41, file: !41, line: 14, type: !142, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!219 = !DILocalVariable(name: "tid", arg: 1, scope: !218, file: !41, line: 14, type: !11)
!220 = !DILocation(line: 14, column: 19, scope: !218)
!221 = !DILocation(line: 16, column: 9, scope: !222)
!222 = distinct !DILexicalBlock(scope: !218, file: !41, line: 16, column: 9)
!223 = !DILocation(line: 16, column: 13, scope: !222)
!224 = !DILocation(line: 16, column: 9, scope: !218)
!225 = !DILocation(line: 17, column: 9, scope: !226)
!226 = distinct !DILexicalBlock(scope: !227, file: !41, line: 17, column: 9)
!227 = distinct !DILexicalBlock(scope: !222, file: !41, line: 16, column: 30)
!228 = !DILocation(line: 17, column: 9, scope: !229)
!229 = distinct !DILexicalBlock(scope: !226, file: !41, line: 17, column: 9)
!230 = !DILocation(line: 17, column: 51, scope: !231)
!231 = distinct !DILexicalBlock(scope: !229, file: !41, line: 17, column: 50)
!232 = distinct !{!232, !225, !233, !117}
!233 = !DILocation(line: 17, column: 51, scope: !226)
!234 = !DILocation(line: 18, column: 5, scope: !227)
!235 = !DILocation(line: 19, column: 9, scope: !236)
!236 = distinct !DILexicalBlock(scope: !222, file: !41, line: 18, column: 12)
!237 = !DILocation(line: 21, column: 1, scope: !218)
!238 = distinct !DISubprogram(name: "verification_loop_begin", scope: !141, file: !141, line: 28, type: !63, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!239 = !DILocation(line: 31, column: 1, scope: !238)
!240 = distinct !DISubprogram(name: "verification_spin_start", scope: !141, file: !141, line: 33, type: !63, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!241 = !DILocation(line: 36, column: 1, scope: !240)
!242 = distinct !DISubprogram(name: "caslock_tryacquire", scope: !43, file: !43, line: 59, type: !243, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!243 = !DISubroutineType(types: !244)
!244 = !{!245, !247}
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !246)
!246 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!247 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!248 = !DILocalVariable(name: "l", arg: 1, scope: !242, file: !43, line: 59, type: !247)
!249 = !DILocation(line: 59, column: 31, scope: !242)
!250 = !DILocation(line: 61, column: 35, scope: !242)
!251 = !DILocation(line: 61, column: 38, scope: !242)
!252 = !DILocation(line: 61, column: 12, scope: !242)
!253 = !DILocation(line: 61, column: 50, scope: !242)
!254 = !DILocation(line: 61, column: 5, scope: !242)
!255 = distinct !DISubprogram(name: "verification_spin_end", scope: !141, file: !141, line: 38, type: !256, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!256 = !DISubroutineType(types: !257)
!257 = !{null, !87}
!258 = !DILocalVariable(name: "v", arg: 1, scope: !255, file: !141, line: 38, type: !87)
!259 = !DILocation(line: 38, column: 27, scope: !255)
!260 = !DILocation(line: 41, column: 1, scope: !255)
!261 = distinct !DISubprogram(name: "caslock_acquire", scope: !43, file: !43, line: 47, type: !262, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!262 = !DISubroutineType(types: !263)
!263 = !{null, !247}
!264 = !DILocalVariable(name: "l", arg: 1, scope: !261, file: !43, line: 47, type: !247)
!265 = !DILocation(line: 47, column: 28, scope: !261)
!266 = !DILocation(line: 49, column: 33, scope: !261)
!267 = !DILocation(line: 49, column: 36, scope: !261)
!268 = !DILocation(line: 49, column: 5, scope: !261)
!269 = !DILocation(line: 50, column: 1, scope: !261)
!270 = distinct !DISubprogram(name: "release", scope: !41, file: !41, line: 24, type: !142, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!271 = !DILocalVariable(name: "tid", arg: 1, scope: !270, file: !41, line: 24, type: !11)
!272 = !DILocation(line: 24, column: 19, scope: !270)
!273 = !DILocation(line: 26, column: 5, scope: !270)
!274 = !DILocation(line: 26, column: 5, scope: !275)
!275 = distinct !DILexicalBlock(scope: !270, file: !41, line: 26, column: 5)
!276 = !DILocation(line: 26, column: 5, scope: !277)
!277 = distinct !DILexicalBlock(scope: !275, file: !41, line: 26, column: 5)
!278 = !DILocation(line: 26, column: 5, scope: !279)
!279 = distinct !DILexicalBlock(scope: !277, file: !41, line: 26, column: 5)
!280 = !DILocation(line: 27, column: 5, scope: !270)
!281 = !DILocation(line: 28, column: 1, scope: !270)
!282 = distinct !DISubprogram(name: "caslock_release", scope: !43, file: !43, line: 69, type: !262, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!283 = !DILocalVariable(name: "l", arg: 1, scope: !282, file: !43, line: 69, type: !247)
!284 = !DILocation(line: 69, column: 28, scope: !282)
!285 = !DILocation(line: 71, column: 26, scope: !282)
!286 = !DILocation(line: 71, column: 29, scope: !282)
!287 = !DILocation(line: 71, column: 5, scope: !282)
!288 = !DILocation(line: 72, column: 1, scope: !282)
!289 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !290, file: !290, line: 1110, type: !291, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!290 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!291 = !DISubroutineType(types: !292)
!292 = !{!11, !293, !11, !11}
!293 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!294 = !DILocalVariable(name: "a", arg: 1, scope: !289, file: !290, line: 1110, type: !293)
!295 = !DILocation(line: 1110, column: 36, scope: !289)
!296 = !DILocalVariable(name: "e", arg: 2, scope: !289, file: !290, line: 1110, type: !11)
!297 = !DILocation(line: 1110, column: 49, scope: !289)
!298 = !DILocalVariable(name: "v", arg: 3, scope: !289, file: !290, line: 1110, type: !11)
!299 = !DILocation(line: 1110, column: 62, scope: !289)
!300 = !DILocalVariable(name: "exp", scope: !289, file: !290, line: 1112, type: !11)
!301 = !DILocation(line: 1112, column: 15, scope: !289)
!302 = !DILocation(line: 1112, column: 32, scope: !289)
!303 = !DILocation(line: 1113, column: 5, scope: !289)
!304 = !{i64 2147945429}
!305 = !DILocation(line: 1114, column: 34, scope: !289)
!306 = !DILocation(line: 1114, column: 37, scope: !289)
!307 = !DILocation(line: 1114, column: 58, scope: !289)
!308 = !DILocation(line: 1114, column: 5, scope: !289)
!309 = !DILocation(line: 1117, column: 5, scope: !289)
!310 = !{i64 2147945483}
!311 = !DILocation(line: 1118, column: 12, scope: !289)
!312 = !DILocation(line: 1118, column: 5, scope: !289)
!313 = distinct !DISubprogram(name: "vatomic32_await_eq_set_acq", scope: !314, file: !314, line: 7488, type: !291, scopeLine: 7489, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!314 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!315 = !DILocalVariable(name: "a", arg: 1, scope: !313, file: !314, line: 7488, type: !293)
!316 = !DILocation(line: 7488, column: 41, scope: !313)
!317 = !DILocalVariable(name: "c", arg: 2, scope: !313, file: !314, line: 7488, type: !11)
!318 = !DILocation(line: 7488, column: 54, scope: !313)
!319 = !DILocalVariable(name: "v", arg: 3, scope: !313, file: !314, line: 7488, type: !11)
!320 = !DILocation(line: 7488, column: 67, scope: !313)
!321 = !DILocation(line: 7490, column: 5, scope: !313)
!322 = !DILocation(line: 7491, column: 38, scope: !323)
!323 = distinct !DILexicalBlock(scope: !313, file: !314, line: 7490, column: 8)
!324 = !DILocation(line: 7491, column: 41, scope: !323)
!325 = !DILocation(line: 7491, column: 15, scope: !323)
!326 = !DILocation(line: 7492, column: 5, scope: !323)
!327 = !DILocation(line: 7492, column: 36, scope: !313)
!328 = !DILocation(line: 7492, column: 39, scope: !313)
!329 = !DILocation(line: 7492, column: 42, scope: !313)
!330 = !DILocation(line: 7492, column: 14, scope: !313)
!331 = !DILocation(line: 7492, column: 48, scope: !313)
!332 = !DILocation(line: 7492, column: 45, scope: !313)
!333 = distinct !{!333, !321, !334, !117}
!334 = !DILocation(line: 7492, column: 49, scope: !313)
!335 = !DILocation(line: 7493, column: 12, scope: !313)
!336 = !DILocation(line: 7493, column: 5, scope: !313)
!337 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !314, file: !314, line: 4407, type: !338, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!338 = !DISubroutineType(types: !339)
!339 = !{!11, !293, !11}
!340 = !DILocalVariable(name: "a", arg: 1, scope: !337, file: !314, line: 4407, type: !293)
!341 = !DILocation(line: 4407, column: 37, scope: !337)
!342 = !DILocalVariable(name: "c", arg: 2, scope: !337, file: !314, line: 4407, type: !11)
!343 = !DILocation(line: 4407, column: 50, scope: !337)
!344 = !DILocalVariable(name: "ret", scope: !337, file: !314, line: 4409, type: !11)
!345 = !DILocation(line: 4409, column: 15, scope: !337)
!346 = !DILocation(line: 4409, column: 21, scope: !337)
!347 = !DILocalVariable(name: "o", scope: !337, file: !314, line: 4410, type: !11)
!348 = !DILocation(line: 4410, column: 15, scope: !337)
!349 = !DILocation(line: 4411, column: 5, scope: !350)
!350 = distinct !DILexicalBlock(scope: !337, file: !314, line: 4411, column: 5)
!351 = !DILocation(line: 4411, column: 5, scope: !352)
!352 = distinct !DILexicalBlock(scope: !350, file: !314, line: 4411, column: 5)
!353 = !DILocation(line: 4412, column: 9, scope: !354)
!354 = distinct !DILexicalBlock(scope: !352, file: !314, line: 4411, column: 52)
!355 = !DILocation(line: 4412, column: 9, scope: !356)
!356 = distinct !DILexicalBlock(scope: !354, file: !314, line: 4412, column: 9)
!357 = !DILocation(line: 4413, column: 15, scope: !354)
!358 = !DILocation(line: 4413, column: 13, scope: !354)
!359 = !DILocation(line: 4414, column: 5, scope: !354)
!360 = distinct !{!360, !349, !361, !117}
!361 = !DILocation(line: 4414, column: 5, scope: !350)
!362 = !DILocation(line: 4415, column: 12, scope: !337)
!363 = !DILocation(line: 4415, column: 5, scope: !337)
!364 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !290, file: !290, line: 201, type: !365, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!365 = !DISubroutineType(types: !366)
!366 = !{!11, !293}
!367 = !DILocalVariable(name: "a", arg: 1, scope: !364, file: !290, line: 201, type: !293)
!368 = !DILocation(line: 201, column: 33, scope: !364)
!369 = !DILocation(line: 203, column: 5, scope: !364)
!370 = !{i64 2147940233}
!371 = !DILocalVariable(name: "tmp", scope: !364, file: !290, line: 204, type: !11)
!372 = !DILocation(line: 204, column: 15, scope: !364)
!373 = !DILocation(line: 205, column: 10, scope: !364)
!374 = !DILocation(line: 205, column: 13, scope: !364)
!375 = !DILocation(line: 204, column: 32, scope: !364)
!376 = !DILocation(line: 206, column: 5, scope: !364)
!377 = !{i64 2147940279}
!378 = !DILocation(line: 207, column: 12, scope: !364)
!379 = !DILocation(line: 207, column: 5, scope: !364)
!380 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !290, file: !290, line: 446, type: !381, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!381 = !DISubroutineType(types: !382)
!382 = !{null, !293, !11}
!383 = !DILocalVariable(name: "a", arg: 1, scope: !380, file: !290, line: 446, type: !293)
!384 = !DILocation(line: 446, column: 34, scope: !380)
!385 = !DILocalVariable(name: "v", arg: 2, scope: !380, file: !290, line: 446, type: !11)
!386 = !DILocation(line: 446, column: 47, scope: !380)
!387 = !DILocation(line: 448, column: 5, scope: !380)
!388 = !{i64 2147941661}
!389 = !DILocation(line: 449, column: 23, scope: !380)
!390 = !DILocation(line: 449, column: 26, scope: !380)
!391 = !DILocation(line: 449, column: 30, scope: !380)
!392 = !DILocation(line: 449, column: 5, scope: !380)
!393 = !DILocation(line: 450, column: 5, scope: !380)
!394 = !{i64 2147941707}
!395 = !DILocation(line: 451, column: 1, scope: !380)
