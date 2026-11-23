; ModuleID = '/opt/libvsync/test/spinlock/caslock.c'
source_filename = "/opt/libvsync/test/spinlock/caslock.c"
target datalayout = "e-m:e-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

%struct.caslock_s = type { %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !52
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !18
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !25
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
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !75
  unreachable, !dbg !75

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !79
  %8 = icmp eq i32 %7, 4, !dbg !79
  br i1 %8, label %9, label %10, !dbg !82

9:                                                ; preds = %6
  br label %11, !dbg !82

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !79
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
    #dbg_declare(ptr %3, !97, !DIExpression(), !99)
  store i64 0, ptr %3, align 8, !dbg !99
  br label %5, !dbg !100

5:                                                ; preds = %14, %0
  %6 = load i64, ptr %3, align 8, !dbg !101
  %7 = icmp ult i64 %6, 3, !dbg !103
  br i1 %7, label %8, label %17, !dbg !104

8:                                                ; preds = %5
  %9 = load i64, ptr %3, align 8, !dbg !105
  %10 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %9, !dbg !107
  %11 = load i64, ptr %3, align 8, !dbg !108
  %12 = inttoptr i64 %11 to ptr, !dbg !109
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !110
  br label %14, !dbg !111

14:                                               ; preds = %8
  %15 = load i64, ptr %3, align 8, !dbg !112
  %16 = add i64 %15, 1, !dbg !112
  store i64 %16, ptr %3, align 8, !dbg !112
  br label %5, !dbg !113, !llvm.loop !114

17:                                               ; preds = %5
  call void @post(), !dbg !117
    #dbg_declare(ptr %4, !118, !DIExpression(), !120)
  store i64 0, ptr %4, align 8, !dbg !120
  br label %18, !dbg !121

18:                                               ; preds = %26, %17
  %19 = load i64, ptr %4, align 8, !dbg !122
  %20 = icmp ult i64 %19, 3, !dbg !124
  br i1 %20, label %21, label %29, !dbg !125

21:                                               ; preds = %18
  %22 = load i64, ptr %4, align 8, !dbg !126
  %23 = getelementptr inbounds [3 x i64], ptr %2, i64 0, i64 %22, !dbg !128
  %24 = load i64, ptr %23, align 8, !dbg !128
  %25 = call i32 @pthread_join(i64 noundef %24, ptr noundef null), !dbg !129
  br label %26, !dbg !130

26:                                               ; preds = %21
  %27 = load i64, ptr %4, align 8, !dbg !131
  %28 = add i64 %27, 1, !dbg !131
  store i64 %28, ptr %4, align 8, !dbg !131
  br label %18, !dbg !132, !llvm.loop !133

29:                                               ; preds = %18
  call void @check(), !dbg !135
  call void @fini(), !dbg !136
  ret i32 0, !dbg !137
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone uwtable
define internal ptr @run(ptr noundef %0) #0 !dbg !138 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !141, !DIExpression(), !142)
    #dbg_declare(ptr %3, !143, !DIExpression(), !144)
  %7 = load ptr, ptr %2, align 8, !dbg !145
  %8 = ptrtoint ptr %7 to i64, !dbg !146
  %9 = trunc i64 %8 to i32, !dbg !146
  store i32 %9, ptr %3, align 4, !dbg !144
    #dbg_declare(ptr %4, !147, !DIExpression(), !149)
  store i32 0, ptr %4, align 4, !dbg !149
  br label %10, !dbg !150

10:                                               ; preds = %65, %1
  %11 = load i32, ptr %4, align 4, !dbg !151
  %12 = icmp eq i32 %11, 0, !dbg !153
  br i1 %12, label %22, label %13, !dbg !154

13:                                               ; preds = %10
  %14 = load i32, ptr %4, align 4, !dbg !155
  %15 = icmp eq i32 %14, 1, !dbg !155
  br i1 %15, label %16, label %20, !dbg !155

16:                                               ; preds = %13
  %17 = load i32, ptr %3, align 4, !dbg !155
  %18 = add i32 %17, 1, !dbg !155
  %19 = icmp ult i32 %18, 2, !dbg !155
  br label %20

20:                                               ; preds = %16, %13
  %21 = phi i1 [ false, %13 ], [ %19, %16 ], !dbg !156
  br label %22, !dbg !154

22:                                               ; preds = %20, %10
  %23 = phi i1 [ true, %10 ], [ %21, %20 ]
  br i1 %23, label %24, label %68, !dbg !157

24:                                               ; preds = %22
    #dbg_declare(ptr %5, !158, !DIExpression(), !161)
  store i32 0, ptr %5, align 4, !dbg !161
  br label %25, !dbg !162

25:                                               ; preds = %41, %24
  %26 = load i32, ptr %5, align 4, !dbg !163
  %27 = icmp eq i32 %26, 0, !dbg !165
  br i1 %27, label %37, label %28, !dbg !166

28:                                               ; preds = %25
  %29 = load i32, ptr %5, align 4, !dbg !167
  %30 = icmp eq i32 %29, 1, !dbg !167
  br i1 %30, label %31, label %35, !dbg !167

31:                                               ; preds = %28
  %32 = load i32, ptr %3, align 4, !dbg !167
  %33 = add i32 %32, 1, !dbg !167
  %34 = icmp ult i32 %33, 1, !dbg !167
  br label %35

35:                                               ; preds = %31, %28
  %36 = phi i1 [ false, %28 ], [ %34, %31 ], !dbg !168
  br label %37, !dbg !166

37:                                               ; preds = %35, %25
  %38 = phi i1 [ true, %25 ], [ %36, %35 ]
  br i1 %38, label %39, label %44, !dbg !169

39:                                               ; preds = %37
  %40 = load i32, ptr %3, align 4, !dbg !170
  call void @acquire(i32 noundef %40), !dbg !172
  call void @cs(), !dbg !173
  br label %41, !dbg !174

41:                                               ; preds = %39
  %42 = load i32, ptr %5, align 4, !dbg !175
  %43 = add nsw i32 %42, 1, !dbg !175
  store i32 %43, ptr %5, align 4, !dbg !175
  br label %25, !dbg !176, !llvm.loop !177

44:                                               ; preds = %37
    #dbg_declare(ptr %6, !179, !DIExpression(), !181)
  store i32 0, ptr %6, align 4, !dbg !181
  br label %45, !dbg !182

45:                                               ; preds = %61, %44
  %46 = load i32, ptr %6, align 4, !dbg !183
  %47 = icmp eq i32 %46, 0, !dbg !185
  br i1 %47, label %57, label %48, !dbg !186

48:                                               ; preds = %45
  %49 = load i32, ptr %6, align 4, !dbg !187
  %50 = icmp eq i32 %49, 1, !dbg !187
  br i1 %50, label %51, label %55, !dbg !187

51:                                               ; preds = %48
  %52 = load i32, ptr %3, align 4, !dbg !187
  %53 = add i32 %52, 1, !dbg !187
  %54 = icmp ult i32 %53, 1, !dbg !187
  br label %55

55:                                               ; preds = %51, %48
  %56 = phi i1 [ false, %48 ], [ %54, %51 ], !dbg !188
  br label %57, !dbg !186

57:                                               ; preds = %55, %45
  %58 = phi i1 [ true, %45 ], [ %56, %55 ]
  br i1 %58, label %59, label %64, !dbg !189

59:                                               ; preds = %57
  %60 = load i32, ptr %3, align 4, !dbg !190
  call void @release(i32 noundef %60), !dbg !192
  br label %61, !dbg !193

61:                                               ; preds = %59
  %62 = load i32, ptr %6, align 4, !dbg !194
  %63 = add nsw i32 %62, 1, !dbg !194
  store i32 %63, ptr %6, align 4, !dbg !194
  br label %45, !dbg !195, !llvm.loop !196

64:                                               ; preds = %57
  br label %65, !dbg !198

65:                                               ; preds = %64
  %66 = load i32, ptr %4, align 4, !dbg !199
  %67 = add nsw i32 %66, 1, !dbg !199
  store i32 %67, ptr %4, align 4, !dbg !199
  br label %10, !dbg !200, !llvm.loop !201

68:                                               ; preds = %22
  ret ptr null, !dbg !203
}

declare i32 @pthread_join(i64 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @acquire(i32 noundef %0) #0 !dbg !204 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !207, !DIExpression(), !208)
  %4 = load i32, ptr %2, align 4, !dbg !209
  %5 = icmp eq i32 %4, 2, !dbg !211
  br i1 %5, label %6, label %11, !dbg !212

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !213, !DIExpression(), !217)
  %7 = call i1 @caslock_tryacquire(ptr noundef @lock), !dbg !218
  %8 = zext i1 %7 to i8, !dbg !217
  store i8 %8, ptr %3, align 1, !dbg !217
  %9 = load i8, ptr %3, align 1, !dbg !219
  %10 = trunc i8 %9 to i1, !dbg !219
  call void @verification_assume(i1 noundef %10), !dbg !220
  br label %12, !dbg !221

11:                                               ; preds = %1
  call void @caslock_acquire(ptr noundef @lock), !dbg !222
  br label %12

12:                                               ; preds = %11, %6
  ret void, !dbg !224
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i1 @caslock_tryacquire(ptr noundef %0) #0 !dbg !225 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !229, !DIExpression(), !230)
  %3 = load ptr, ptr %2, align 8, !dbg !231
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !232
  %5 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !233
  %6 = icmp eq i32 %5, 0, !dbg !234
  ret i1 %6, !dbg !235
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @verification_assume(i1 noundef %0) #0 !dbg !236 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !240, !DIExpression(), !241)
  %4 = load i8, ptr %2, align 1, !dbg !242
  %5 = trunc i8 %4 to i1, !dbg !242
  %6 = zext i1 %5 to i32, !dbg !242
  call void @__VERIFIER_assume(i32 noundef %6), !dbg !243
  ret void, !dbg !244
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @caslock_acquire(ptr noundef %0) #0 !dbg !245 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !248, !DIExpression(), !249)
  %3 = load ptr, ptr %2, align 8, !dbg !250
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !251
  %5 = call i32 @vatomic32_await_eq_set_acq(ptr noundef %4, i32 noundef 0, i32 noundef 1), !dbg !252
  ret void, !dbg !253
}

; Function Attrs: noinline nounwind optnone uwtable
define dso_local void @release(i32 noundef %0) #0 !dbg !254 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !255, !DIExpression(), !256)
  br label %3, !dbg !257

3:                                                ; preds = %1
  br label %4, !dbg !258

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !260
  br label %6, !dbg !260

6:                                                ; preds = %4
  br label %7, !dbg !262

7:                                                ; preds = %6
  br label %8, !dbg !260

8:                                                ; preds = %7
  br label %9, !dbg !258

9:                                                ; preds = %8
  call void @caslock_release(ptr noundef @lock), !dbg !264
  ret void, !dbg !265
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @caslock_release(ptr noundef %0) #0 !dbg !266 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !267, !DIExpression(), !268)
  %3 = load ptr, ptr %2, align 8, !dbg !269
  %4 = getelementptr inbounds %struct.caslock_s, ptr %3, i32 0, i32 0, !dbg !270
  call void @vatomic32_write_rel(ptr noundef %4, i32 noundef 0), !dbg !271
  ret void, !dbg !272
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !273 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !278, !DIExpression(), !279)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !280, !DIExpression(), !281)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !282, !DIExpression(), !283)
    #dbg_declare(ptr %7, !284, !DIExpression(), !285)
  %10 = load i32, ptr %5, align 4, !dbg !286
  store i32 %10, ptr %7, align 4, !dbg !285
  call void asm sideeffect "", "~{memory}"() #5, !dbg !287, !srcloc !288
  %11 = load ptr, ptr %4, align 8, !dbg !289
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !290
  %13 = load i32, ptr %6, align 4, !dbg !291
  store i32 %13, ptr %8, align 4, !dbg !292
  %14 = load i32, ptr %7, align 4, !dbg !292
  %15 = load i32, ptr %8, align 4, !dbg !292
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !292
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !292
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !292
  br i1 %18, label %20, label %19, !dbg !292

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !292
  br label %20, !dbg !292

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !292
  store i8 %21, ptr %9, align 1, !dbg !292
  %22 = load i8, ptr %9, align 1, !dbg !292
  %23 = trunc i8 %22 to i1, !dbg !292
  call void asm sideeffect "", "~{memory}"() #5, !dbg !293, !srcloc !294
  %24 = load i32, ptr %7, align 4, !dbg !295
  ret i32 %24, !dbg !296
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_set_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !297 {
  %4 = alloca ptr, align 8
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 8
    #dbg_declare(ptr %4, !299, !DIExpression(), !300)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !301, !DIExpression(), !302)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !303, !DIExpression(), !304)
  br label %7, !dbg !305

7:                                                ; preds = %11, %3
  %8 = load ptr, ptr %4, align 8, !dbg !306
  %9 = load i32, ptr %5, align 4, !dbg !308
  %10 = call i32 @vatomic32_await_eq_rlx(ptr noundef %8, i32 noundef %9), !dbg !309
  br label %11, !dbg !310

11:                                               ; preds = %7
  %12 = load ptr, ptr %4, align 8, !dbg !311
  %13 = load i32, ptr %5, align 4, !dbg !312
  %14 = load i32, ptr %6, align 4, !dbg !313
  %15 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %12, i32 noundef %13, i32 noundef %14), !dbg !314
  %16 = load i32, ptr %5, align 4, !dbg !315
  %17 = icmp ne i32 %15, %16, !dbg !316
  br i1 %17, label %7, label %18, !dbg !310, !llvm.loop !317

18:                                               ; preds = %11
  %19 = load i32, ptr %5, align 4, !dbg !319
  ret i32 %19, !dbg !320
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_await_eq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !321 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !326, !DIExpression(), !327)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !328, !DIExpression(), !329)
    #dbg_declare(ptr %5, !330, !DIExpression(), !331)
  %8 = load i32, ptr %4, align 4, !dbg !332
  store i32 %8, ptr %5, align 4, !dbg !331
    #dbg_declare(ptr %6, !333, !DIExpression(), !334)
  store i32 0, ptr %6, align 4, !dbg !334
    #dbg_declare(ptr %7, !335, !DIExpression(), !337)
  store i32 0, ptr %7, align 4, !dbg !337
  br label %9, !dbg !337

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 8, !dbg !338
  %11 = call i32 @vatomic32_read_rlx(ptr noundef %10), !dbg !338
  store i32 %11, ptr %6, align 4, !dbg !338
  %12 = load i32, ptr %4, align 4, !dbg !338
  %13 = icmp ne i32 %11, %12, !dbg !338
  %14 = zext i1 %13 to i32, !dbg !338
  store i32 %14, ptr %7, align 4, !dbg !338
  %15 = load i32, ptr %7, align 4, !dbg !338
  %16 = icmp ne i32 %15, 0, !dbg !337
  br i1 %16, label %17, label %21, !dbg !337

17:                                               ; preds = %9
  br label %18, !dbg !340

18:                                               ; preds = %17
  br label %19, !dbg !342

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !344
  store i32 %20, ptr %5, align 4, !dbg !345
  br label %9, !dbg !338, !llvm.loop !346

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !348
  ret i32 %22, !dbg !349
}

; Function Attrs: noinline nounwind optnone uwtable
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !350 {
  %2 = alloca ptr, align 8
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !353, !DIExpression(), !354)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !355, !srcloc !356
    #dbg_declare(ptr %3, !357, !DIExpression(), !358)
  %5 = load ptr, ptr %2, align 8, !dbg !359
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !360
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !361
  store i32 %7, ptr %4, align 4, !dbg !361
  %8 = load i32, ptr %4, align 4, !dbg !361
  store i32 %8, ptr %3, align 4, !dbg !358
  call void asm sideeffect "", "~{memory}"() #5, !dbg !362, !srcloc !363
  %9 = load i32, ptr %3, align 4, !dbg !364
  ret i32 %9, !dbg !365
}

; Function Attrs: noinline nounwind optnone uwtable
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !366 {
  %3 = alloca ptr, align 8
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 8
    #dbg_declare(ptr %3, !369, !DIExpression(), !370)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !371, !DIExpression(), !372)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !373, !srcloc !374
  %6 = load ptr, ptr %3, align 8, !dbg !375
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !376
  %8 = load i32, ptr %4, align 4, !dbg !377
  store i32 %8, ptr %5, align 4, !dbg !378
  %9 = load i32, ptr %5, align 4, !dbg !378
  store atomic i32 %9, ptr %7 release, align 4, !dbg !378
  call void asm sideeffect "", "~{memory}"() #5, !dbg !379, !srcloc !380
  ret void, !dbg !381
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !20, line: 105, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !17, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/caslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "4ce40ddb70bd2ebe6cd7e2c2b72a8604")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 79, baseType: !10)
!9 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned long", size: 64, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !12)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !13, line: 26, baseType: !14)
!13 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !15, line: 42, baseType: !16)
!15 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!16 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!17 = !{!18, !25, !30, !34, !39, !0, !52}
!18 = !DIGlobalVariableExpression(var: !19, expr: !DIExpression())
!19 = distinct !DIGlobalVariable(scope: null, file: !20, line: 117, type: !21, isLocal: true, isDefinition: true)
!20 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 136, elements: !23)
!22 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!23 = !{!24}
!24 = !DISubrange(count: 17)
!25 = !DIGlobalVariableExpression(var: !26, expr: !DIExpression())
!26 = distinct !DIGlobalVariable(scope: null, file: !20, line: 117, type: !27, isLocal: true, isDefinition: true)
!27 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 408, elements: !28)
!28 = !{!29}
!29 = !DISubrange(count: 51)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !20, line: 117, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !33, size: 136, elements: !23)
!33 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !22)
!34 = !DIGlobalVariableExpression(var: !35, expr: !DIExpression())
!35 = distinct !DIGlobalVariable(scope: null, file: !20, line: 118, type: !36, isLocal: true, isDefinition: true)
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !22, size: 176, elements: !37)
!37 = !{!38}
!38 = !DISubrange(count: 22)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !41, line: 11, type: !42, isLocal: false, isDefinition: true)
!41 = !DIFile(filename: "libvsync/test/spinlock/caslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "4ce40ddb70bd2ebe6cd7e2c2b72a8604")
!42 = !DIDerivedType(tag: DW_TAG_typedef, name: "caslock_t", file: !43, line: 22, baseType: !44)
!43 = !DIFile(filename: "libvsync/include/vsync/spinlock/caslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9bdc916cb4c7f37ddf64021d12109a8a")
!44 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "caslock_s", file: !43, line: 20, size: 32, elements: !45)
!45 = !{!46}
!46 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !44, file: !43, line: 21, baseType: !47, size: 32, align: 32)
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !48, line: 35, baseType: !49)
!48 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!49 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !48, line: 33, size: 32, align: 32, elements: !50)
!50 = !{!51}
!51 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !49, file: !48, line: 34, baseType: !11, size: 32)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !20, line: 106, type: !11, isLocal: true, isDefinition: true)
!54 = !{i32 7, !"Dwarf Version", i32 5}
!55 = !{i32 2, !"Debug Info Version", i32 3}
!56 = !{i32 1, !"wchar_size", i32 4}
!57 = !{i32 8, !"PIC Level", i32 2}
!58 = !{i32 7, !"PIE Level", i32 2}
!59 = !{i32 7, !"uwtable", i32 2}
!60 = !{i32 7, !"frame-pointer", i32 1}
!61 = !{!"Debian clang version 19.1.7 (3+b1)"}
!62 = distinct !DISubprogram(name: "init", scope: !20, file: !20, line: 73, type: !63, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!63 = !DISubroutineType(types: !64)
!64 = !{null}
!65 = !DILocation(line: 75, column: 1, scope: !62)
!66 = distinct !DISubprogram(name: "post", scope: !20, file: !20, line: 82, type: !63, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!67 = !DILocation(line: 84, column: 1, scope: !66)
!68 = distinct !DISubprogram(name: "fini", scope: !20, file: !20, line: 91, type: !63, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!69 = !DILocation(line: 93, column: 1, scope: !68)
!70 = distinct !DISubprogram(name: "cs", scope: !20, file: !20, line: 109, type: !63, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!71 = !DILocation(line: 111, column: 11, scope: !70)
!72 = !DILocation(line: 112, column: 11, scope: !70)
!73 = !DILocation(line: 113, column: 1, scope: !70)
!74 = distinct !DISubprogram(name: "check", scope: !20, file: !20, line: 115, type: !63, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!75 = !DILocation(line: 117, column: 5, scope: !76)
!76 = distinct !DILexicalBlock(scope: !77, file: !20, line: 117, column: 5)
!77 = distinct !DILexicalBlock(scope: !74, file: !20, line: 117, column: 5)
!78 = !DILocation(line: 117, column: 5, scope: !77)
!79 = !DILocation(line: 118, column: 5, scope: !80)
!80 = distinct !DILexicalBlock(scope: !81, file: !20, line: 118, column: 5)
!81 = distinct !DILexicalBlock(scope: !74, file: !20, line: 118, column: 5)
!82 = !DILocation(line: 118, column: 5, scope: !81)
!83 = !DILocation(line: 119, column: 1, scope: !74)
!84 = distinct !DISubprogram(name: "main", scope: !20, file: !20, line: 145, type: !85, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!85 = !DISubroutineType(types: !86)
!86 = !{!87}
!87 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!88 = !{}
!89 = !DILocalVariable(name: "t", scope: !84, file: !20, line: 147, type: !90)
!90 = !DICompositeType(tag: DW_TAG_array_type, baseType: !91, size: 192, elements: !93)
!91 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !92, line: 27, baseType: !10)
!92 = !DIFile(filename: "/usr/aarch64-linux-gnu/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!93 = !{!94}
!94 = !DISubrange(count: 3)
!95 = !DILocation(line: 147, column: 15, scope: !84)
!96 = !DILocation(line: 154, column: 5, scope: !84)
!97 = !DILocalVariable(name: "i", scope: !98, file: !20, line: 156, type: !6)
!98 = distinct !DILexicalBlock(scope: !84, file: !20, line: 156, column: 5)
!99 = !DILocation(line: 156, column: 21, scope: !98)
!100 = !DILocation(line: 156, column: 10, scope: !98)
!101 = !DILocation(line: 156, column: 28, scope: !102)
!102 = distinct !DILexicalBlock(scope: !98, file: !20, line: 156, column: 5)
!103 = !DILocation(line: 156, column: 30, scope: !102)
!104 = !DILocation(line: 156, column: 5, scope: !98)
!105 = !DILocation(line: 157, column: 33, scope: !106)
!106 = distinct !DILexicalBlock(scope: !102, file: !20, line: 156, column: 47)
!107 = !DILocation(line: 157, column: 31, scope: !106)
!108 = !DILocation(line: 157, column: 53, scope: !106)
!109 = !DILocation(line: 157, column: 45, scope: !106)
!110 = !DILocation(line: 157, column: 15, scope: !106)
!111 = !DILocation(line: 158, column: 5, scope: !106)
!112 = !DILocation(line: 156, column: 43, scope: !102)
!113 = !DILocation(line: 156, column: 5, scope: !102)
!114 = distinct !{!114, !104, !115, !116}
!115 = !DILocation(line: 158, column: 5, scope: !98)
!116 = !{!"llvm.loop.mustprogress"}
!117 = !DILocation(line: 160, column: 5, scope: !84)
!118 = !DILocalVariable(name: "i", scope: !119, file: !20, line: 162, type: !6)
!119 = distinct !DILexicalBlock(scope: !84, file: !20, line: 162, column: 5)
!120 = !DILocation(line: 162, column: 21, scope: !119)
!121 = !DILocation(line: 162, column: 10, scope: !119)
!122 = !DILocation(line: 162, column: 28, scope: !123)
!123 = distinct !DILexicalBlock(scope: !119, file: !20, line: 162, column: 5)
!124 = !DILocation(line: 162, column: 30, scope: !123)
!125 = !DILocation(line: 162, column: 5, scope: !119)
!126 = !DILocation(line: 163, column: 30, scope: !127)
!127 = distinct !DILexicalBlock(scope: !123, file: !20, line: 162, column: 47)
!128 = !DILocation(line: 163, column: 28, scope: !127)
!129 = !DILocation(line: 163, column: 15, scope: !127)
!130 = !DILocation(line: 164, column: 5, scope: !127)
!131 = !DILocation(line: 162, column: 43, scope: !123)
!132 = !DILocation(line: 162, column: 5, scope: !123)
!133 = distinct !{!133, !125, !134, !116}
!134 = !DILocation(line: 164, column: 5, scope: !119)
!135 = !DILocation(line: 171, column: 5, scope: !84)
!136 = !DILocation(line: 172, column: 5, scope: !84)
!137 = !DILocation(line: 174, column: 5, scope: !84)
!138 = distinct !DISubprogram(name: "run", scope: !20, file: !20, line: 123, type: !139, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!139 = !DISubroutineType(types: !140)
!140 = !{!5, !5}
!141 = !DILocalVariable(name: "arg", arg: 1, scope: !138, file: !20, line: 123, type: !5)
!142 = !DILocation(line: 123, column: 11, scope: !138)
!143 = !DILocalVariable(name: "tid", scope: !138, file: !20, line: 125, type: !11)
!144 = !DILocation(line: 125, column: 15, scope: !138)
!145 = !DILocation(line: 125, column: 33, scope: !138)
!146 = !DILocation(line: 125, column: 21, scope: !138)
!147 = !DILocalVariable(name: "i", scope: !148, file: !20, line: 129, type: !87)
!148 = distinct !DILexicalBlock(scope: !138, file: !20, line: 129, column: 5)
!149 = !DILocation(line: 129, column: 14, scope: !148)
!150 = !DILocation(line: 129, column: 10, scope: !148)
!151 = !DILocation(line: 129, column: 21, scope: !152)
!152 = distinct !DILexicalBlock(scope: !148, file: !20, line: 129, column: 5)
!153 = !DILocation(line: 129, column: 23, scope: !152)
!154 = !DILocation(line: 129, column: 28, scope: !152)
!155 = !DILocation(line: 129, column: 31, scope: !152)
!156 = !DILocation(line: 0, scope: !152)
!157 = !DILocation(line: 129, column: 5, scope: !148)
!158 = !DILocalVariable(name: "j", scope: !159, file: !20, line: 133, type: !87)
!159 = distinct !DILexicalBlock(scope: !160, file: !20, line: 133, column: 9)
!160 = distinct !DILexicalBlock(scope: !152, file: !20, line: 129, column: 63)
!161 = !DILocation(line: 133, column: 18, scope: !159)
!162 = !DILocation(line: 133, column: 14, scope: !159)
!163 = !DILocation(line: 133, column: 25, scope: !164)
!164 = distinct !DILexicalBlock(scope: !159, file: !20, line: 133, column: 9)
!165 = !DILocation(line: 133, column: 27, scope: !164)
!166 = !DILocation(line: 133, column: 32, scope: !164)
!167 = !DILocation(line: 133, column: 35, scope: !164)
!168 = !DILocation(line: 0, scope: !164)
!169 = !DILocation(line: 133, column: 9, scope: !159)
!170 = !DILocation(line: 134, column: 21, scope: !171)
!171 = distinct !DILexicalBlock(scope: !164, file: !20, line: 133, column: 67)
!172 = !DILocation(line: 134, column: 13, scope: !171)
!173 = !DILocation(line: 135, column: 13, scope: !171)
!174 = !DILocation(line: 136, column: 9, scope: !171)
!175 = !DILocation(line: 133, column: 63, scope: !164)
!176 = !DILocation(line: 133, column: 9, scope: !164)
!177 = distinct !{!177, !169, !178, !116}
!178 = !DILocation(line: 136, column: 9, scope: !159)
!179 = !DILocalVariable(name: "j", scope: !180, file: !20, line: 137, type: !87)
!180 = distinct !DILexicalBlock(scope: !160, file: !20, line: 137, column: 9)
!181 = !DILocation(line: 137, column: 18, scope: !180)
!182 = !DILocation(line: 137, column: 14, scope: !180)
!183 = !DILocation(line: 137, column: 25, scope: !184)
!184 = distinct !DILexicalBlock(scope: !180, file: !20, line: 137, column: 9)
!185 = !DILocation(line: 137, column: 27, scope: !184)
!186 = !DILocation(line: 137, column: 32, scope: !184)
!187 = !DILocation(line: 137, column: 35, scope: !184)
!188 = !DILocation(line: 0, scope: !184)
!189 = !DILocation(line: 137, column: 9, scope: !180)
!190 = !DILocation(line: 138, column: 21, scope: !191)
!191 = distinct !DILexicalBlock(scope: !184, file: !20, line: 137, column: 67)
!192 = !DILocation(line: 138, column: 13, scope: !191)
!193 = !DILocation(line: 139, column: 9, scope: !191)
!194 = !DILocation(line: 137, column: 63, scope: !184)
!195 = !DILocation(line: 137, column: 9, scope: !184)
!196 = distinct !{!196, !189, !197, !116}
!197 = !DILocation(line: 139, column: 9, scope: !180)
!198 = !DILocation(line: 140, column: 5, scope: !160)
!199 = !DILocation(line: 129, column: 59, scope: !152)
!200 = !DILocation(line: 129, column: 5, scope: !152)
!201 = distinct !{!201, !157, !202, !116}
!202 = !DILocation(line: 140, column: 5, scope: !148)
!203 = !DILocation(line: 141, column: 5, scope: !138)
!204 = distinct !DISubprogram(name: "acquire", scope: !41, file: !41, line: 14, type: !205, scopeLine: 15, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!205 = !DISubroutineType(types: !206)
!206 = !{null, !11}
!207 = !DILocalVariable(name: "tid", arg: 1, scope: !204, file: !41, line: 14, type: !11)
!208 = !DILocation(line: 14, column: 19, scope: !204)
!209 = !DILocation(line: 16, column: 9, scope: !210)
!210 = distinct !DILexicalBlock(scope: !204, file: !41, line: 16, column: 9)
!211 = !DILocation(line: 16, column: 13, scope: !210)
!212 = !DILocation(line: 16, column: 9, scope: !204)
!213 = !DILocalVariable(name: "acquired", scope: !214, file: !41, line: 18, type: !215)
!214 = distinct !DILexicalBlock(scope: !210, file: !41, line: 16, column: 30)
!215 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !216)
!216 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!217 = !DILocation(line: 18, column: 17, scope: !214)
!218 = !DILocation(line: 18, column: 28, scope: !214)
!219 = !DILocation(line: 19, column: 29, scope: !214)
!220 = !DILocation(line: 19, column: 9, scope: !214)
!221 = !DILocation(line: 23, column: 5, scope: !214)
!222 = !DILocation(line: 24, column: 9, scope: !223)
!223 = distinct !DILexicalBlock(scope: !210, file: !41, line: 23, column: 12)
!224 = !DILocation(line: 26, column: 1, scope: !204)
!225 = distinct !DISubprogram(name: "caslock_tryacquire", scope: !43, file: !43, line: 59, type: !226, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!226 = !DISubroutineType(types: !227)
!227 = !{!215, !228}
!228 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !42, size: 64)
!229 = !DILocalVariable(name: "l", arg: 1, scope: !225, file: !43, line: 59, type: !228)
!230 = !DILocation(line: 59, column: 31, scope: !225)
!231 = !DILocation(line: 61, column: 35, scope: !225)
!232 = !DILocation(line: 61, column: 38, scope: !225)
!233 = !DILocation(line: 61, column: 12, scope: !225)
!234 = !DILocation(line: 61, column: 50, scope: !225)
!235 = !DILocation(line: 61, column: 5, scope: !225)
!236 = distinct !DISubprogram(name: "verification_assume", scope: !237, file: !237, line: 113, type: !238, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!237 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!238 = !DISubroutineType(types: !239)
!239 = !{null, !215}
!240 = !DILocalVariable(name: "cond", arg: 1, scope: !236, file: !237, line: 113, type: !215)
!241 = !DILocation(line: 113, column: 29, scope: !236)
!242 = !DILocation(line: 115, column: 23, scope: !236)
!243 = !DILocation(line: 115, column: 5, scope: !236)
!244 = !DILocation(line: 116, column: 1, scope: !236)
!245 = distinct !DISubprogram(name: "caslock_acquire", scope: !43, file: !43, line: 47, type: !246, scopeLine: 48, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!246 = !DISubroutineType(types: !247)
!247 = !{null, !228}
!248 = !DILocalVariable(name: "l", arg: 1, scope: !245, file: !43, line: 47, type: !228)
!249 = !DILocation(line: 47, column: 28, scope: !245)
!250 = !DILocation(line: 49, column: 33, scope: !245)
!251 = !DILocation(line: 49, column: 36, scope: !245)
!252 = !DILocation(line: 49, column: 5, scope: !245)
!253 = !DILocation(line: 50, column: 1, scope: !245)
!254 = distinct !DISubprogram(name: "release", scope: !41, file: !41, line: 29, type: !205, scopeLine: 30, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !88)
!255 = !DILocalVariable(name: "tid", arg: 1, scope: !254, file: !41, line: 29, type: !11)
!256 = !DILocation(line: 29, column: 19, scope: !254)
!257 = !DILocation(line: 31, column: 5, scope: !254)
!258 = !DILocation(line: 31, column: 5, scope: !259)
!259 = distinct !DILexicalBlock(scope: !254, file: !41, line: 31, column: 5)
!260 = !DILocation(line: 31, column: 5, scope: !261)
!261 = distinct !DILexicalBlock(scope: !259, file: !41, line: 31, column: 5)
!262 = !DILocation(line: 31, column: 5, scope: !263)
!263 = distinct !DILexicalBlock(scope: !261, file: !41, line: 31, column: 5)
!264 = !DILocation(line: 32, column: 5, scope: !254)
!265 = !DILocation(line: 33, column: 1, scope: !254)
!266 = distinct !DISubprogram(name: "caslock_release", scope: !43, file: !43, line: 69, type: !246, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!267 = !DILocalVariable(name: "l", arg: 1, scope: !266, file: !43, line: 69, type: !228)
!268 = !DILocation(line: 69, column: 28, scope: !266)
!269 = !DILocation(line: 71, column: 26, scope: !266)
!270 = !DILocation(line: 71, column: 29, scope: !266)
!271 = !DILocation(line: 71, column: 5, scope: !266)
!272 = !DILocation(line: 72, column: 1, scope: !266)
!273 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !274, file: !274, line: 1083, type: !275, scopeLine: 1084, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!274 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!275 = !DISubroutineType(types: !276)
!276 = !{!11, !277, !11, !11}
!277 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 64)
!278 = !DILocalVariable(name: "a", arg: 1, scope: !273, file: !274, line: 1083, type: !277)
!279 = !DILocation(line: 1083, column: 36, scope: !273)
!280 = !DILocalVariable(name: "e", arg: 2, scope: !273, file: !274, line: 1083, type: !11)
!281 = !DILocation(line: 1083, column: 49, scope: !273)
!282 = !DILocalVariable(name: "v", arg: 3, scope: !273, file: !274, line: 1083, type: !11)
!283 = !DILocation(line: 1083, column: 62, scope: !273)
!284 = !DILocalVariable(name: "exp", scope: !273, file: !274, line: 1085, type: !11)
!285 = !DILocation(line: 1085, column: 15, scope: !273)
!286 = !DILocation(line: 1085, column: 32, scope: !273)
!287 = !DILocation(line: 1086, column: 5, scope: !273)
!288 = !{i64 2147949900}
!289 = !DILocation(line: 1087, column: 34, scope: !273)
!290 = !DILocation(line: 1087, column: 37, scope: !273)
!291 = !DILocation(line: 1087, column: 58, scope: !273)
!292 = !DILocation(line: 1087, column: 5, scope: !273)
!293 = !DILocation(line: 1089, column: 5, scope: !273)
!294 = !{i64 2147949942}
!295 = !DILocation(line: 1090, column: 12, scope: !273)
!296 = !DILocation(line: 1090, column: 5, scope: !273)
!297 = distinct !DISubprogram(name: "vatomic32_await_eq_set_acq", scope: !298, file: !298, line: 7304, type: !275, scopeLine: 7305, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!298 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!299 = !DILocalVariable(name: "a", arg: 1, scope: !297, file: !298, line: 7304, type: !277)
!300 = !DILocation(line: 7304, column: 41, scope: !297)
!301 = !DILocalVariable(name: "c", arg: 2, scope: !297, file: !298, line: 7304, type: !11)
!302 = !DILocation(line: 7304, column: 54, scope: !297)
!303 = !DILocalVariable(name: "v", arg: 3, scope: !297, file: !298, line: 7304, type: !11)
!304 = !DILocation(line: 7304, column: 67, scope: !297)
!305 = !DILocation(line: 7306, column: 5, scope: !297)
!306 = !DILocation(line: 7307, column: 38, scope: !307)
!307 = distinct !DILexicalBlock(scope: !297, file: !298, line: 7306, column: 8)
!308 = !DILocation(line: 7307, column: 41, scope: !307)
!309 = !DILocation(line: 7307, column: 15, scope: !307)
!310 = !DILocation(line: 7308, column: 5, scope: !307)
!311 = !DILocation(line: 7308, column: 36, scope: !297)
!312 = !DILocation(line: 7308, column: 39, scope: !297)
!313 = !DILocation(line: 7308, column: 42, scope: !297)
!314 = !DILocation(line: 7308, column: 14, scope: !297)
!315 = !DILocation(line: 7308, column: 48, scope: !297)
!316 = !DILocation(line: 7308, column: 45, scope: !297)
!317 = distinct !{!317, !305, !318, !116}
!318 = !DILocation(line: 7308, column: 49, scope: !297)
!319 = !DILocation(line: 7309, column: 12, scope: !297)
!320 = !DILocation(line: 7309, column: 5, scope: !297)
!321 = distinct !DISubprogram(name: "vatomic32_await_eq_rlx", scope: !298, file: !298, line: 4407, type: !322, scopeLine: 4408, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!322 = !DISubroutineType(types: !323)
!323 = !{!11, !324, !11}
!324 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !325, size: 64)
!325 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !47)
!326 = !DILocalVariable(name: "a", arg: 1, scope: !321, file: !298, line: 4407, type: !324)
!327 = !DILocation(line: 4407, column: 43, scope: !321)
!328 = !DILocalVariable(name: "c", arg: 2, scope: !321, file: !298, line: 4407, type: !11)
!329 = !DILocation(line: 4407, column: 56, scope: !321)
!330 = !DILocalVariable(name: "ret", scope: !321, file: !298, line: 4409, type: !11)
!331 = !DILocation(line: 4409, column: 15, scope: !321)
!332 = !DILocation(line: 4409, column: 21, scope: !321)
!333 = !DILocalVariable(name: "o", scope: !321, file: !298, line: 4410, type: !11)
!334 = !DILocation(line: 4410, column: 15, scope: !321)
!335 = !DILocalVariable(name: "tmp", scope: !336, file: !298, line: 4411, type: !87)
!336 = distinct !DILexicalBlock(scope: !321, file: !298, line: 4411, column: 5)
!337 = !DILocation(line: 4411, column: 5, scope: !336)
!338 = !DILocation(line: 4411, column: 5, scope: !339)
!339 = distinct !DILexicalBlock(scope: !336, file: !298, line: 4411, column: 5)
!340 = !DILocation(line: 4412, column: 9, scope: !341)
!341 = distinct !DILexicalBlock(scope: !339, file: !298, line: 4411, column: 52)
!342 = !DILocation(line: 4412, column: 9, scope: !343)
!343 = distinct !DILexicalBlock(scope: !341, file: !298, line: 4412, column: 9)
!344 = !DILocation(line: 4413, column: 15, scope: !341)
!345 = !DILocation(line: 4413, column: 13, scope: !341)
!346 = distinct !{!346, !337, !347, !116}
!347 = !DILocation(line: 4414, column: 5, scope: !336)
!348 = !DILocation(line: 4415, column: 12, scope: !321)
!349 = !DILocation(line: 4415, column: 5, scope: !321)
!350 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !274, file: !274, line: 193, type: !351, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!351 = !DISubroutineType(types: !352)
!352 = !{!11, !324}
!353 = !DILocalVariable(name: "a", arg: 1, scope: !350, file: !274, line: 193, type: !324)
!354 = !DILocation(line: 193, column: 39, scope: !350)
!355 = !DILocation(line: 195, column: 5, scope: !350)
!356 = !{i64 2147945124}
!357 = !DILocalVariable(name: "tmp", scope: !350, file: !274, line: 196, type: !11)
!358 = !DILocation(line: 196, column: 15, scope: !350)
!359 = !DILocation(line: 196, column: 49, scope: !350)
!360 = !DILocation(line: 196, column: 52, scope: !350)
!361 = !DILocation(line: 196, column: 32, scope: !350)
!362 = !DILocation(line: 197, column: 5, scope: !350)
!363 = !{i64 2147945164}
!364 = !DILocation(line: 198, column: 12, scope: !350)
!365 = !DILocation(line: 198, column: 5, scope: !350)
!366 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !274, file: !274, line: 428, type: !367, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !88)
!367 = !DISubroutineType(types: !368)
!368 = !{null, !277, !11}
!369 = !DILocalVariable(name: "a", arg: 1, scope: !366, file: !274, line: 428, type: !277)
!370 = !DILocation(line: 428, column: 34, scope: !366)
!371 = !DILocalVariable(name: "v", arg: 2, scope: !366, file: !274, line: 428, type: !11)
!372 = !DILocation(line: 428, column: 47, scope: !366)
!373 = !DILocation(line: 430, column: 5, scope: !366)
!374 = !{i64 2147946450}
!375 = !DILocation(line: 431, column: 23, scope: !366)
!376 = !DILocation(line: 431, column: 26, scope: !366)
!377 = !DILocation(line: 431, column: 30, scope: !366)
!378 = !DILocation(line: 431, column: 5, scope: !366)
!379 = !DILocation(line: 432, column: 5, scope: !366)
!380 = !{i64 2147946490}
!381 = !DILocation(line: 433, column: 1, scope: !366)
