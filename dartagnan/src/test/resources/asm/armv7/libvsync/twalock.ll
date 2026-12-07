; ModuleID = '/opt/libvsync/test/spinlock/twalock.c'
source_filename = "/opt/libvsync/test/spinlock/twalock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.twalock_s = type { %struct.vatomic32_s, %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }
%struct.twa_counter_s = type { %struct.vatomic32_s }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !61
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !17
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 0)\00", align 1, !dbg !33
@lock = dso_local global %struct.twalock_s zeroinitializer, align 4, !dbg !38
@__twa_array = dso_local global [4096 x %struct.twa_counter_s] zeroinitializer, align 4, !dbg !52

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !71 {
  ret void, !dbg !74
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !75 {
  ret void, !dbg !76
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !77 {
  ret void, !dbg !78
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !79 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !80
  %2 = add i32 %1, 1, !dbg !80
  store i32 %2, ptr @g_cs_x, align 4, !dbg !80
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !81
  %4 = add i32 %3, 1, !dbg !81
  store i32 %4, ptr @g_cs_y, align 4, !dbg !81
  ret void, !dbg !82
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !83 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !84
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !84
  %3 = icmp eq i32 %1, %2, !dbg !84
  br i1 %3, label %4, label %5, !dbg !87

4:                                                ; preds = %0
  br label %6, !dbg !87

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 100, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !84
  unreachable, !dbg !84

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !88
  %8 = icmp eq i32 %7, 3, !dbg !88
  br i1 %8, label %9, label %10, !dbg !91

9:                                                ; preds = %6
  br label %11, !dbg !91

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 101, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !88
  unreachable, !dbg !88

11:                                               ; preds = %9
  ret void, !dbg !92
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !93 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !98, !DIExpression(), !105)
  call void @init(), !dbg !106
  call void @verification_loop_bound(i32 noundef 4), !dbg !107
    #dbg_declare(ptr %3, !108, !DIExpression(), !110)
  store i32 0, ptr %3, align 4, !dbg !110
  br label %5, !dbg !111

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !112
  %7 = icmp ult i32 %6, 3, !dbg !114
  br i1 %7, label %8, label %17, !dbg !115

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !116
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !118
  %11 = load i32, ptr %3, align 4, !dbg !119
  %12 = inttoptr i32 %11 to ptr, !dbg !120
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !121
  br label %14, !dbg !122

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !123
  %16 = add i32 %15, 1, !dbg !123
  store i32 %16, ptr %3, align 4, !dbg !123
  br label %5, !dbg !124, !llvm.loop !125

17:                                               ; preds = %5
  call void @post(), !dbg !128
  call void @verification_loop_bound(i32 noundef 4), !dbg !129
    #dbg_declare(ptr %4, !130, !DIExpression(), !132)
  store i32 0, ptr %4, align 4, !dbg !132
  br label %18, !dbg !133

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !134
  %20 = icmp ult i32 %19, 3, !dbg !136
  br i1 %20, label %21, label %29, !dbg !137

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !138
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !140
  %24 = load i32, ptr %23, align 4, !dbg !140
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !141
  br label %26, !dbg !142

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !143
  %28 = add i32 %27, 1, !dbg !143
  store i32 %28, ptr %4, align 4, !dbg !143
  br label %18, !dbg !144, !llvm.loop !145

29:                                               ; preds = %18
  call void @check(), !dbg !147
  call void @fini(), !dbg !148
  ret i32 0, !dbg !149
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !150 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !154, !DIExpression(), !155)
  %3 = load i32, ptr %2, align 4, !dbg !156
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !157
  ret void, !dbg !158
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !159 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !162, !DIExpression(), !163)
    #dbg_declare(ptr %3, !164, !DIExpression(), !165)
  %7 = load ptr, ptr %2, align 4, !dbg !166
  %8 = ptrtoint ptr %7 to i32, !dbg !167
  store i32 %8, ptr %3, align 4, !dbg !165
  call void @verification_loop_bound(i32 noundef 2), !dbg !168
    #dbg_declare(ptr %4, !169, !DIExpression(), !171)
  store i32 0, ptr %4, align 4, !dbg !171
  br label %9, !dbg !172

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !173
  %11 = icmp eq i32 %10, 0, !dbg !175
  br i1 %11, label %21, label %12, !dbg !176

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !177
  %14 = icmp eq i32 %13, 1, !dbg !177
  br i1 %14, label %15, label %19, !dbg !177

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !177
  %17 = add i32 %16, 1, !dbg !177
  %18 = icmp ult i32 %17, 1, !dbg !177
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !178
  br label %21, !dbg !176

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !179

23:                                               ; preds = %21
  call void @verification_loop_bound(i32 noundef 2), !dbg !180
    #dbg_declare(ptr %5, !182, !DIExpression(), !184)
  store i32 0, ptr %5, align 4, !dbg !184
  br label %24, !dbg !185

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !186
  %26 = icmp eq i32 %25, 0, !dbg !188
  br i1 %26, label %36, label %27, !dbg !189

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !190
  %29 = icmp eq i32 %28, 1, !dbg !190
  br i1 %29, label %30, label %34, !dbg !190

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !190
  %32 = add i32 %31, 1, !dbg !190
  %33 = icmp ult i32 %32, 1, !dbg !190
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !191
  br label %36, !dbg !189

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !192

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !193
  call void @acquire(i32 noundef %39), !dbg !195
  call void @cs(), !dbg !196
  br label %40, !dbg !197

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !198
  %42 = add nsw i32 %41, 1, !dbg !198
  store i32 %42, ptr %5, align 4, !dbg !198
  br label %24, !dbg !199, !llvm.loop !200

43:                                               ; preds = %36
  call void @verification_loop_bound(i32 noundef 2), !dbg !202
    #dbg_declare(ptr %6, !203, !DIExpression(), !205)
  store i32 0, ptr %6, align 4, !dbg !205
  br label %44, !dbg !206

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !207
  %46 = icmp eq i32 %45, 0, !dbg !209
  br i1 %46, label %56, label %47, !dbg !210

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !211
  %49 = icmp eq i32 %48, 1, !dbg !211
  br i1 %49, label %50, label %54, !dbg !211

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !211
  %52 = add i32 %51, 1, !dbg !211
  %53 = icmp ult i32 %52, 1, !dbg !211
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !212
  br label %56, !dbg !210

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !213

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !214
  call void @release(i32 noundef %59), !dbg !216
  br label %60, !dbg !217

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !218
  %62 = add nsw i32 %61, 1, !dbg !218
  store i32 %62, ptr %6, align 4, !dbg !218
  br label %44, !dbg !219, !llvm.loop !220

63:                                               ; preds = %56
  br label %64, !dbg !222

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !223
  %66 = add nsw i32 %65, 1, !dbg !223
  store i32 %66, ptr %4, align 4, !dbg !223
  br label %9, !dbg !224, !llvm.loop !225

67:                                               ; preds = %21
  ret ptr null, !dbg !227
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !228 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !229, !DIExpression(), !230)
  %3 = load i32, ptr %2, align 4, !dbg !231
  %4 = icmp eq i32 %3, 2, !dbg !233
  br i1 %4, label %5, label %16, !dbg !234

5:                                                ; preds = %1
  call void @verification_loop_begin(), !dbg !235
  br label %6, !dbg !235

6:                                                ; preds = %14, %5
  call void @verification_spin_start(), !dbg !238
  %7 = call zeroext i1 @twalock_tryacquire(ptr noundef @lock), !dbg !238
  br i1 %7, label %9, label %8, !dbg !238

8:                                                ; preds = %6
  br label %10, !dbg !238

9:                                                ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !238
  br label %10, !dbg !238

10:                                               ; preds = %9, %8
  %11 = phi i32 [ 1, %8 ], [ 0, %9 ], !dbg !238
  %12 = icmp ne i32 %11, 0, !dbg !235
  br i1 %12, label %13, label %15, !dbg !235

13:                                               ; preds = %10
  br label %14, !dbg !240

14:                                               ; preds = %13
  call void @verification_spin_end(i32 noundef 0), !dbg !238
  br label %6, !dbg !238, !llvm.loop !242

15:                                               ; preds = %10
  br label %17, !dbg !244

16:                                               ; preds = %1
  call void @twalock_acquire(ptr noundef @lock), !dbg !245
  br label %17

17:                                               ; preds = %16, %15
  ret void, !dbg !247
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !248 {
  ret void, !dbg !249
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !250 {
  ret void, !dbg !251
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @twalock_tryacquire(ptr noundef %0) #0 !dbg !252 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !258, !DIExpression(), !259)
    #dbg_declare(ptr %3, !260, !DIExpression(), !261)
  %4 = load ptr, ptr %2, align 4, !dbg !262
  %5 = getelementptr inbounds %struct.twalock_s, ptr %4, i32 0, i32 1, !dbg !263
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !264
  store i32 %6, ptr %3, align 4, !dbg !261
  %7 = load ptr, ptr %2, align 4, !dbg !265
  %8 = getelementptr inbounds %struct.twalock_s, ptr %7, i32 0, i32 0, !dbg !266
  %9 = load i32, ptr %3, align 4, !dbg !267
  %10 = load i32, ptr %3, align 4, !dbg !268
  %11 = add i32 %10, 1, !dbg !269
  %12 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %8, i32 noundef %9, i32 noundef %11), !dbg !270
  %13 = load i32, ptr %3, align 4, !dbg !271
  %14 = icmp eq i32 %12, %13, !dbg !272
  ret i1 %14, !dbg !273
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !274 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !277, !DIExpression(), !278)
  ret void, !dbg !279
}

; Function Attrs: noinline nounwind optnone
define internal void @twalock_acquire(ptr noundef %0) #0 !dbg !280 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !283, !DIExpression(), !284)
    #dbg_declare(ptr %3, !285, !DIExpression(), !286)
  %5 = load ptr, ptr %2, align 4, !dbg !287
  %6 = getelementptr inbounds %struct.twalock_s, ptr %5, i32 0, i32 0, !dbg !288
  %7 = call i32 @vatomic32_get_inc_rlx(ptr noundef %6), !dbg !289
  store i32 %7, ptr %3, align 4, !dbg !286
    #dbg_declare(ptr %4, !290, !DIExpression(), !291)
  %8 = load i32, ptr %3, align 4, !dbg !292
  %9 = load ptr, ptr %2, align 4, !dbg !292
  %10 = getelementptr inbounds %struct.twalock_s, ptr %9, i32 0, i32 1, !dbg !292
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !292
  %12 = sub i32 %8, %11, !dbg !292
  store i32 %12, ptr %4, align 4, !dbg !291
  %13 = load i32, ptr %4, align 4, !dbg !293
  %14 = icmp eq i32 %13, 0, !dbg !295
  br i1 %14, label %15, label %16, !dbg !296

15:                                               ; preds = %1
  br label %27, !dbg !297

16:                                               ; preds = %1
  %17 = load i32, ptr %4, align 4, !dbg !299
  %18 = icmp ugt i32 %17, 1, !dbg !301
  br i1 %18, label %19, label %22, !dbg !302

19:                                               ; preds = %16
  %20 = load ptr, ptr %2, align 4, !dbg !303
  %21 = load i32, ptr %3, align 4, !dbg !305
  call void @_twalock_acquire_slowpath(ptr noundef %20, i32 noundef %21), !dbg !306
  br label %22, !dbg !307

22:                                               ; preds = %19, %16
  %23 = load ptr, ptr %2, align 4, !dbg !308
  %24 = getelementptr inbounds %struct.twalock_s, ptr %23, i32 0, i32 1, !dbg !309
  %25 = load i32, ptr %3, align 4, !dbg !310
  %26 = call i32 @vatomic32_await_eq_acq(ptr noundef %24, i32 noundef %25), !dbg !311
  br label %27, !dbg !312

27:                                               ; preds = %22, %15
  ret void, !dbg !312
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !313 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !314, !DIExpression(), !315)
  br label %3, !dbg !316

3:                                                ; preds = %1
  br label %4, !dbg !317

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !319
  br label %6, !dbg !319

6:                                                ; preds = %4
  br label %7, !dbg !321

7:                                                ; preds = %6
  br label %8, !dbg !319

8:                                                ; preds = %7
  br label %9, !dbg !317

9:                                                ; preds = %8
  call void @twalock_release(ptr noundef @lock), !dbg !323
  ret void, !dbg !324
}

; Function Attrs: noinline nounwind optnone
define internal void @twalock_release(ptr noundef %0) #0 !dbg !325 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !326, !DIExpression(), !327)
    #dbg_declare(ptr %3, !328, !DIExpression(), !329)
  %4 = load ptr, ptr %2, align 4, !dbg !330
  %5 = getelementptr inbounds %struct.twalock_s, ptr %4, i32 0, i32 1, !dbg !331
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !332
  %7 = add i32 %6, 1, !dbg !333
  store i32 %7, ptr %3, align 4, !dbg !329
  %8 = load ptr, ptr %2, align 4, !dbg !334
  %9 = getelementptr inbounds %struct.twalock_s, ptr %8, i32 0, i32 1, !dbg !335
  %10 = load i32, ptr %3, align 4, !dbg !336
  call void @vatomic32_write_rel(ptr noundef %9, i32 noundef %10), !dbg !337
  %11 = load i32, ptr %3, align 4, !dbg !338
  %12 = add i32 %11, 1, !dbg !338
  %13 = urem i32 %12, 4096, !dbg !338
  %14 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @__twa_array, i32 0, i32 %13, !dbg !338
  %15 = getelementptr inbounds %struct.twa_counter_s, ptr %14, i32 0, i32 0, !dbg !338
  call void @vatomic32_inc_rel(ptr noundef %15), !dbg !339
  ret void, !dbg !340
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !341 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !346, !DIExpression(), !347)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !348, !srcloc !349
    #dbg_declare(ptr %3, !350, !DIExpression(), !351)
  %5 = load ptr, ptr %2, align 4, !dbg !352
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !353
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !354
  store i32 %7, ptr %4, align 4, !dbg !354
  %8 = load i32, ptr %4, align 4, !dbg !354
  store i32 %8, ptr %3, align 4, !dbg !351
  call void asm sideeffect "", "~{memory}"() #5, !dbg !355, !srcloc !356
  %9 = load i32, ptr %3, align 4, !dbg !357
  ret i32 %9, !dbg !358
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !359 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !362, !DIExpression(), !363)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !364, !DIExpression(), !365)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !366, !DIExpression(), !367)
    #dbg_declare(ptr %7, !368, !DIExpression(), !369)
  %10 = load i32, ptr %5, align 4, !dbg !370
  store i32 %10, ptr %7, align 4, !dbg !369
  call void asm sideeffect "", "~{memory}"() #5, !dbg !371, !srcloc !372
  %11 = load ptr, ptr %4, align 4, !dbg !373
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !374
  %13 = load i32, ptr %6, align 4, !dbg !375
  store i32 %13, ptr %8, align 4, !dbg !376
  %14 = load i32, ptr %7, align 4, !dbg !376
  %15 = load i32, ptr %8, align 4, !dbg !376
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 monotonic monotonic, align 4, !dbg !376
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !376
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !376
  br i1 %18, label %20, label %19, !dbg !376

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !376
  br label %20, !dbg !376

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !376
  store i8 %21, ptr %9, align 1, !dbg !376
  %22 = load i8, ptr %9, align 1, !dbg !376
  %23 = trunc i8 %22 to i1, !dbg !376
  call void asm sideeffect "", "~{memory}"() #5, !dbg !377, !srcloc !378
  %24 = load i32, ptr %7, align 4, !dbg !379
  ret i32 %24, !dbg !380
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !381 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !383, !DIExpression(), !384)
  %3 = load ptr, ptr %2, align 4, !dbg !385
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !386
  ret i32 %4, !dbg !387
}

; Function Attrs: noinline nounwind optnone
define internal void @_twalock_acquire_slowpath(ptr noundef %0, i32 noundef %1) #0 !dbg !388 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !391, !DIExpression(), !392)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !393, !DIExpression(), !394)
    #dbg_declare(ptr %5, !395, !DIExpression(), !396)
  %9 = load i32, ptr %4, align 4, !dbg !397
  %10 = urem i32 %9, 4096, !dbg !397
  store i32 %10, ptr %5, align 4, !dbg !396
    #dbg_declare(ptr %6, !398, !DIExpression(), !399)
  %11 = load i32, ptr %5, align 4, !dbg !400
  %12 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @__twa_array, i32 0, i32 %11, !dbg !400
  %13 = getelementptr inbounds %struct.twa_counter_s, ptr %12, i32 0, i32 0, !dbg !400
  %14 = call i32 @vatomic32_read_acq(ptr noundef %13), !dbg !401
  store i32 %14, ptr %6, align 4, !dbg !399
    #dbg_declare(ptr %7, !402, !DIExpression(), !403)
  %15 = load ptr, ptr %3, align 4, !dbg !404
  %16 = getelementptr inbounds %struct.twalock_s, ptr %15, i32 0, i32 1, !dbg !405
  %17 = call i32 @vatomic32_read_rlx(ptr noundef %16), !dbg !406
  store i32 %17, ptr %7, align 4, !dbg !403
    #dbg_declare(ptr %8, !407, !DIExpression(), !408)
  %18 = load i32, ptr %4, align 4, !dbg !409
  %19 = load i32, ptr %7, align 4, !dbg !409
  %20 = sub i32 %18, %19, !dbg !409
  store i32 %20, ptr %8, align 4, !dbg !408
  br label %21, !dbg !410

21:                                               ; preds = %24, %2
  %22 = load i32, ptr %8, align 4, !dbg !411
  %23 = icmp ugt i32 %22, 1, !dbg !412
  br i1 %23, label %24, label %35, !dbg !410

24:                                               ; preds = %21
  %25 = load i32, ptr %5, align 4, !dbg !413
  %26 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @__twa_array, i32 0, i32 %25, !dbg !413
  %27 = getelementptr inbounds %struct.twa_counter_s, ptr %26, i32 0, i32 0, !dbg !413
  %28 = load i32, ptr %6, align 4, !dbg !415
  %29 = call i32 @vatomic32_await_neq_acq(ptr noundef %27, i32 noundef %28), !dbg !416
  store i32 %29, ptr %6, align 4, !dbg !417
  %30 = load i32, ptr %4, align 4, !dbg !418
  %31 = load ptr, ptr %3, align 4, !dbg !418
  %32 = getelementptr inbounds %struct.twalock_s, ptr %31, i32 0, i32 1, !dbg !418
  %33 = call i32 @vatomic32_read_rlx(ptr noundef %32), !dbg !418
  %34 = sub i32 %30, %33, !dbg !418
  store i32 %34, ptr %8, align 4, !dbg !419
  br label %21, !dbg !410, !llvm.loop !420

35:                                               ; preds = %21
  ret void, !dbg !422
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !423 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !426, !DIExpression(), !427)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !428, !DIExpression(), !429)
    #dbg_declare(ptr %5, !430, !DIExpression(), !431)
  %7 = load i32, ptr %4, align 4, !dbg !432
  store i32 %7, ptr %5, align 4, !dbg !431
    #dbg_declare(ptr %6, !433, !DIExpression(), !434)
  store i32 0, ptr %6, align 4, !dbg !434
  call void @verification_loop_begin(), !dbg !435
  br label %8, !dbg !435

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !437
  %9 = load ptr, ptr %3, align 4, !dbg !437
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !437
  store i32 %10, ptr %6, align 4, !dbg !437
  %11 = load i32, ptr %4, align 4, !dbg !437
  %12 = icmp ne i32 %10, %11, !dbg !437
  br i1 %12, label %13, label %14, !dbg !437

13:                                               ; preds = %8
  br label %15, !dbg !437

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !437
  br label %15, !dbg !437

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !437
  %17 = icmp ne i32 %16, 0, !dbg !435
  br i1 %17, label %18, label %23, !dbg !435

18:                                               ; preds = %15
  br label %19, !dbg !439

19:                                               ; preds = %18
  br label %20, !dbg !441

20:                                               ; preds = %19
  %21 = load i32, ptr %6, align 4, !dbg !443
  store i32 %21, ptr %5, align 4, !dbg !444
  br label %22, !dbg !445

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !437
  br label %8, !dbg !437, !llvm.loop !446

23:                                               ; preds = %15
  %24 = load i32, ptr %5, align 4, !dbg !448
  ret i32 %24, !dbg !449
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !450 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !451, !DIExpression(), !452)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !453, !DIExpression(), !454)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !455, !srcloc !456
    #dbg_declare(ptr %5, !457, !DIExpression(), !458)
  %8 = load ptr, ptr %3, align 4, !dbg !459
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !460
  %10 = load i32, ptr %4, align 4, !dbg !461
  store i32 %10, ptr %6, align 4, !dbg !462
  %11 = load i32, ptr %6, align 4, !dbg !462
  %12 = atomicrmw add ptr %9, i32 %11 monotonic, align 4, !dbg !462
  store i32 %12, ptr %7, align 4, !dbg !462
  %13 = load i32, ptr %7, align 4, !dbg !462
  store i32 %13, ptr %5, align 4, !dbg !458
  call void asm sideeffect "", "~{memory}"() #5, !dbg !463, !srcloc !464
  %14 = load i32, ptr %5, align 4, !dbg !465
  ret i32 %14, !dbg !466
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !467 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !468, !DIExpression(), !469)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !470, !srcloc !471
    #dbg_declare(ptr %3, !472, !DIExpression(), !473)
  %5 = load ptr, ptr %2, align 4, !dbg !474
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !475
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !476
  store i32 %7, ptr %4, align 4, !dbg !476
  %8 = load i32, ptr %4, align 4, !dbg !476
  store i32 %8, ptr %3, align 4, !dbg !473
  call void asm sideeffect "", "~{memory}"() #5, !dbg !477, !srcloc !478
  %9 = load i32, ptr %3, align 4, !dbg !479
  ret i32 %9, !dbg !480
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !481 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !482, !DIExpression(), !483)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !484, !DIExpression(), !485)
    #dbg_declare(ptr %5, !486, !DIExpression(), !487)
  store i32 0, ptr %5, align 4, !dbg !487
  call void @verification_loop_begin(), !dbg !488
  br label %6, !dbg !488

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !490
  %7 = load ptr, ptr %3, align 4, !dbg !490
  %8 = call i32 @vatomic32_read_acq(ptr noundef %7), !dbg !490
  store i32 %8, ptr %5, align 4, !dbg !490
  %9 = load i32, ptr %5, align 4, !dbg !490
  %10 = load i32, ptr %4, align 4, !dbg !490
  %11 = icmp eq i32 %9, %10, !dbg !490
  br i1 %11, label %12, label %13, !dbg !490

12:                                               ; preds = %6
  br label %14, !dbg !490

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !490
  br label %14, !dbg !490

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !490
  %16 = icmp ne i32 %15, 0, !dbg !488
  br i1 %16, label %17, label %21, !dbg !488

17:                                               ; preds = %14
  br label %18, !dbg !492

18:                                               ; preds = %17
  br label %19, !dbg !494

19:                                               ; preds = %18
  br label %20, !dbg !496

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !490
  br label %6, !dbg !490, !llvm.loop !497

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !499
  ret i32 %22, !dbg !500
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !501 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !504, !DIExpression(), !505)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !506, !DIExpression(), !507)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !508, !srcloc !509
  %6 = load ptr, ptr %3, align 4, !dbg !510
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !511
  %8 = load i32, ptr %4, align 4, !dbg !512
  store i32 %8, ptr %5, align 4, !dbg !513
  %9 = load i32, ptr %5, align 4, !dbg !513
  store atomic i32 %9, ptr %7 release, align 4, !dbg !513
  call void asm sideeffect "", "~{memory}"() #5, !dbg !514, !srcloc !515
  ret void, !dbg !516
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !517 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !520, !DIExpression(), !521)
  %3 = load ptr, ptr %2, align 4, !dbg !522
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !523
  ret void, !dbg !524
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !525 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !526, !DIExpression(), !527)
  %3 = load ptr, ptr %2, align 4, !dbg !528
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !529
  ret i32 %4, !dbg !530
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !531 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !532, !DIExpression(), !533)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !534, !DIExpression(), !535)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !536, !srcloc !537
    #dbg_declare(ptr %5, !538, !DIExpression(), !539)
  %8 = load ptr, ptr %3, align 4, !dbg !540
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !541
  %10 = load i32, ptr %4, align 4, !dbg !542
  store i32 %10, ptr %6, align 4, !dbg !543
  %11 = load i32, ptr %6, align 4, !dbg !543
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !543
  store i32 %12, ptr %7, align 4, !dbg !543
  %13 = load i32, ptr %7, align 4, !dbg !543
  store i32 %13, ptr %5, align 4, !dbg !539
  call void asm sideeffect "", "~{memory}"() #5, !dbg !544, !srcloc !545
  %14 = load i32, ptr %5, align 4, !dbg !546
  ret i32 %14, !dbg !547
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!63, !64, !65, !66, !67, !68, !69}
!llvm.ident = !{!70}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 88, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/twalock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "5fcf7c6ed18e58349abecc5a77fe2c44")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !12)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !13, line: 26, baseType: !14)
!13 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !15, line: 42, baseType: !10)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!16 = !{!17, !24, !29, !33, !38, !52, !0, !61}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 100, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d689a6987f72148dad99548d545cde0a")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 17)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 100, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 368, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 46)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 100, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 136, elements: !22)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !19, line: 101, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 176, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 22)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !40, line: 10, type: !41, isLocal: false, isDefinition: true)
!40 = !DIFile(filename: "libvsync/test/spinlock/twalock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "5fcf7c6ed18e58349abecc5a77fe2c44")
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "twalock_t", file: !42, line: 56, baseType: !43)
!42 = !DIFile(filename: "libvsync/include/vsync/spinlock/twalock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "df2fdb24b3bbcb4eaf4709f346e14440")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "twalock_s", file: !42, line: 53, size: 64, elements: !44)
!44 = !{!45, !51}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "ticket", scope: !43, file: !42, line: 54, baseType: !46, size: 32, align: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !47, line: 35, baseType: !48)
!47 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !47, line: 33, size: 32, align: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !48, file: !47, line: 34, baseType: !11, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "grant", scope: !43, file: !42, line: 55, baseType: !46, size: 32, align: 32, offset: 32)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "__twa_array", scope: !2, file: !40, line: 9, type: !54, isLocal: false, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 131072, elements: !59)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "twa_counter_t", file: !42, line: 37, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "twa_counter_s", file: !42, line: 35, size: 32, elements: !57)
!57 = !{!58}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !56, file: !42, line: 36, baseType: !46, size: 32, align: 32)
!59 = !{!60}
!60 = !DISubrange(count: 4096)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 89, type: !11, isLocal: true, isDefinition: true)
!63 = !{i32 7, !"Dwarf Version", i32 5}
!64 = !{i32 2, !"Debug Info Version", i32 3}
!65 = !{i32 1, !"wchar_size", i32 4}
!66 = !{i32 1, !"min_enum_size", i32 4}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"PIE Level", i32 2}
!69 = !{i32 7, !"frame-pointer", i32 2}
!70 = !{!"Debian clang version 19.1.7 (3+b1)"}
!71 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 56, type: !72, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!72 = !DISubroutineType(types: !73)
!73 = !{null}
!74 = !DILocation(line: 58, column: 1, scope: !71)
!75 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 65, type: !72, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!76 = !DILocation(line: 67, column: 1, scope: !75)
!77 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 74, type: !72, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DILocation(line: 76, column: 1, scope: !77)
!79 = distinct !DISubprogram(name: "cs", scope: !19, file: !19, line: 92, type: !72, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!80 = !DILocation(line: 94, column: 11, scope: !79)
!81 = !DILocation(line: 95, column: 11, scope: !79)
!82 = !DILocation(line: 96, column: 1, scope: !79)
!83 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 98, type: !72, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 100, column: 5, scope: !85)
!85 = distinct !DILexicalBlock(scope: !86, file: !19, line: 100, column: 5)
!86 = distinct !DILexicalBlock(scope: !83, file: !19, line: 100, column: 5)
!87 = !DILocation(line: 100, column: 5, scope: !86)
!88 = !DILocation(line: 101, column: 5, scope: !89)
!89 = distinct !DILexicalBlock(scope: !90, file: !19, line: 101, column: 5)
!90 = distinct !DILexicalBlock(scope: !83, file: !19, line: 101, column: 5)
!91 = !DILocation(line: 101, column: 5, scope: !90)
!92 = !DILocation(line: 102, column: 1, scope: !83)
!93 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 137, type: !94, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!94 = !DISubroutineType(types: !95)
!95 = !{!96}
!96 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!97 = !{}
!98 = !DILocalVariable(name: "t", scope: !93, file: !19, line: 139, type: !99)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !100, size: 96, elements: !103)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !101, line: 27, baseType: !102)
!101 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!102 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!103 = !{!104}
!104 = !DISubrange(count: 3)
!105 = !DILocation(line: 139, column: 15, scope: !93)
!106 = !DILocation(line: 147, column: 5, scope: !93)
!107 = !DILocation(line: 149, column: 5, scope: !93)
!108 = !DILocalVariable(name: "i", scope: !109, file: !19, line: 150, type: !6)
!109 = distinct !DILexicalBlock(scope: !93, file: !19, line: 150, column: 5)
!110 = !DILocation(line: 150, column: 21, scope: !109)
!111 = !DILocation(line: 150, column: 10, scope: !109)
!112 = !DILocation(line: 150, column: 28, scope: !113)
!113 = distinct !DILexicalBlock(scope: !109, file: !19, line: 150, column: 5)
!114 = !DILocation(line: 150, column: 30, scope: !113)
!115 = !DILocation(line: 150, column: 5, scope: !109)
!116 = !DILocation(line: 151, column: 33, scope: !117)
!117 = distinct !DILexicalBlock(scope: !113, file: !19, line: 150, column: 47)
!118 = !DILocation(line: 151, column: 31, scope: !117)
!119 = !DILocation(line: 151, column: 53, scope: !117)
!120 = !DILocation(line: 151, column: 45, scope: !117)
!121 = !DILocation(line: 151, column: 15, scope: !117)
!122 = !DILocation(line: 152, column: 5, scope: !117)
!123 = !DILocation(line: 150, column: 43, scope: !113)
!124 = !DILocation(line: 150, column: 5, scope: !113)
!125 = distinct !{!125, !115, !126, !127}
!126 = !DILocation(line: 152, column: 5, scope: !109)
!127 = !{!"llvm.loop.mustprogress"}
!128 = !DILocation(line: 154, column: 5, scope: !93)
!129 = !DILocation(line: 156, column: 5, scope: !93)
!130 = !DILocalVariable(name: "i", scope: !131, file: !19, line: 157, type: !6)
!131 = distinct !DILexicalBlock(scope: !93, file: !19, line: 157, column: 5)
!132 = !DILocation(line: 157, column: 21, scope: !131)
!133 = !DILocation(line: 157, column: 10, scope: !131)
!134 = !DILocation(line: 157, column: 28, scope: !135)
!135 = distinct !DILexicalBlock(scope: !131, file: !19, line: 157, column: 5)
!136 = !DILocation(line: 157, column: 30, scope: !135)
!137 = !DILocation(line: 157, column: 5, scope: !131)
!138 = !DILocation(line: 158, column: 30, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !19, line: 157, column: 47)
!140 = !DILocation(line: 158, column: 28, scope: !139)
!141 = !DILocation(line: 158, column: 15, scope: !139)
!142 = !DILocation(line: 159, column: 5, scope: !139)
!143 = !DILocation(line: 157, column: 43, scope: !135)
!144 = !DILocation(line: 157, column: 5, scope: !135)
!145 = distinct !{!145, !137, !146, !127}
!146 = !DILocation(line: 159, column: 5, scope: !131)
!147 = !DILocation(line: 166, column: 5, scope: !93)
!148 = !DILocation(line: 167, column: 5, scope: !93)
!149 = !DILocation(line: 169, column: 5, scope: !93)
!150 = distinct !DISubprogram(name: "verification_loop_bound", scope: !151, file: !151, line: 79, type: !152, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!151 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!152 = !DISubroutineType(types: !153)
!153 = !{null, !11}
!154 = !DILocalVariable(name: "bound", arg: 1, scope: !150, file: !151, line: 79, type: !11)
!155 = !DILocation(line: 79, column: 35, scope: !150)
!156 = !DILocation(line: 81, column: 27, scope: !150)
!157 = !DILocation(line: 81, column: 5, scope: !150)
!158 = !DILocation(line: 82, column: 1, scope: !150)
!159 = distinct !DISubprogram(name: "run", scope: !19, file: !19, line: 112, type: !160, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!160 = !DISubroutineType(types: !161)
!161 = !{!5, !5}
!162 = !DILocalVariable(name: "arg", arg: 1, scope: !159, file: !19, line: 112, type: !5)
!163 = !DILocation(line: 112, column: 11, scope: !159)
!164 = !DILocalVariable(name: "tid", scope: !159, file: !19, line: 114, type: !11)
!165 = !DILocation(line: 114, column: 15, scope: !159)
!166 = !DILocation(line: 114, column: 33, scope: !159)
!167 = !DILocation(line: 114, column: 21, scope: !159)
!168 = !DILocation(line: 118, column: 5, scope: !159)
!169 = !DILocalVariable(name: "i", scope: !170, file: !19, line: 119, type: !96)
!170 = distinct !DILexicalBlock(scope: !159, file: !19, line: 119, column: 5)
!171 = !DILocation(line: 119, column: 14, scope: !170)
!172 = !DILocation(line: 119, column: 10, scope: !170)
!173 = !DILocation(line: 119, column: 21, scope: !174)
!174 = distinct !DILexicalBlock(scope: !170, file: !19, line: 119, column: 5)
!175 = !DILocation(line: 119, column: 23, scope: !174)
!176 = !DILocation(line: 119, column: 28, scope: !174)
!177 = !DILocation(line: 119, column: 31, scope: !174)
!178 = !DILocation(line: 0, scope: !174)
!179 = !DILocation(line: 119, column: 5, scope: !170)
!180 = !DILocation(line: 123, column: 9, scope: !181)
!181 = distinct !DILexicalBlock(scope: !174, file: !19, line: 119, column: 63)
!182 = !DILocalVariable(name: "j", scope: !183, file: !19, line: 124, type: !96)
!183 = distinct !DILexicalBlock(scope: !181, file: !19, line: 124, column: 9)
!184 = !DILocation(line: 124, column: 18, scope: !183)
!185 = !DILocation(line: 124, column: 14, scope: !183)
!186 = !DILocation(line: 124, column: 25, scope: !187)
!187 = distinct !DILexicalBlock(scope: !183, file: !19, line: 124, column: 9)
!188 = !DILocation(line: 124, column: 27, scope: !187)
!189 = !DILocation(line: 124, column: 32, scope: !187)
!190 = !DILocation(line: 124, column: 35, scope: !187)
!191 = !DILocation(line: 0, scope: !187)
!192 = !DILocation(line: 124, column: 9, scope: !183)
!193 = !DILocation(line: 125, column: 21, scope: !194)
!194 = distinct !DILexicalBlock(scope: !187, file: !19, line: 124, column: 67)
!195 = !DILocation(line: 125, column: 13, scope: !194)
!196 = !DILocation(line: 126, column: 13, scope: !194)
!197 = !DILocation(line: 127, column: 9, scope: !194)
!198 = !DILocation(line: 124, column: 63, scope: !187)
!199 = !DILocation(line: 124, column: 9, scope: !187)
!200 = distinct !{!200, !192, !201, !127}
!201 = !DILocation(line: 127, column: 9, scope: !183)
!202 = !DILocation(line: 128, column: 9, scope: !181)
!203 = !DILocalVariable(name: "j", scope: !204, file: !19, line: 129, type: !96)
!204 = distinct !DILexicalBlock(scope: !181, file: !19, line: 129, column: 9)
!205 = !DILocation(line: 129, column: 18, scope: !204)
!206 = !DILocation(line: 129, column: 14, scope: !204)
!207 = !DILocation(line: 129, column: 25, scope: !208)
!208 = distinct !DILexicalBlock(scope: !204, file: !19, line: 129, column: 9)
!209 = !DILocation(line: 129, column: 27, scope: !208)
!210 = !DILocation(line: 129, column: 32, scope: !208)
!211 = !DILocation(line: 129, column: 35, scope: !208)
!212 = !DILocation(line: 0, scope: !208)
!213 = !DILocation(line: 129, column: 9, scope: !204)
!214 = !DILocation(line: 130, column: 21, scope: !215)
!215 = distinct !DILexicalBlock(scope: !208, file: !19, line: 129, column: 67)
!216 = !DILocation(line: 130, column: 13, scope: !215)
!217 = !DILocation(line: 131, column: 9, scope: !215)
!218 = !DILocation(line: 129, column: 63, scope: !208)
!219 = !DILocation(line: 129, column: 9, scope: !208)
!220 = distinct !{!220, !213, !221, !127}
!221 = !DILocation(line: 131, column: 9, scope: !204)
!222 = !DILocation(line: 132, column: 5, scope: !181)
!223 = !DILocation(line: 119, column: 59, scope: !174)
!224 = !DILocation(line: 119, column: 5, scope: !174)
!225 = distinct !{!225, !179, !226, !127}
!226 = !DILocation(line: 132, column: 5, scope: !170)
!227 = !DILocation(line: 133, column: 5, scope: !159)
!228 = distinct !DISubprogram(name: "acquire", scope: !40, file: !40, line: 13, type: !152, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!229 = !DILocalVariable(name: "tid", arg: 1, scope: !228, file: !40, line: 13, type: !11)
!230 = !DILocation(line: 13, column: 19, scope: !228)
!231 = !DILocation(line: 15, column: 9, scope: !232)
!232 = distinct !DILexicalBlock(scope: !228, file: !40, line: 15, column: 9)
!233 = !DILocation(line: 15, column: 13, scope: !232)
!234 = !DILocation(line: 15, column: 9, scope: !228)
!235 = !DILocation(line: 16, column: 9, scope: !236)
!236 = distinct !DILexicalBlock(scope: !237, file: !40, line: 16, column: 9)
!237 = distinct !DILexicalBlock(scope: !232, file: !40, line: 15, column: 30)
!238 = !DILocation(line: 16, column: 9, scope: !239)
!239 = distinct !DILexicalBlock(scope: !236, file: !40, line: 16, column: 9)
!240 = !DILocation(line: 16, column: 51, scope: !241)
!241 = distinct !DILexicalBlock(scope: !239, file: !40, line: 16, column: 50)
!242 = distinct !{!242, !235, !243, !127}
!243 = !DILocation(line: 16, column: 51, scope: !236)
!244 = !DILocation(line: 17, column: 5, scope: !237)
!245 = !DILocation(line: 18, column: 9, scope: !246)
!246 = distinct !DILexicalBlock(scope: !232, file: !40, line: 17, column: 12)
!247 = !DILocation(line: 20, column: 1, scope: !228)
!248 = distinct !DISubprogram(name: "verification_loop_begin", scope: !151, file: !151, line: 28, type: !72, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!249 = !DILocation(line: 31, column: 1, scope: !248)
!250 = distinct !DISubprogram(name: "verification_spin_start", scope: !151, file: !151, line: 33, type: !72, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!251 = !DILocation(line: 36, column: 1, scope: !250)
!252 = distinct !DISubprogram(name: "twalock_tryacquire", scope: !42, file: !42, line: 118, type: !253, scopeLine: 119, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!253 = !DISubroutineType(types: !254)
!254 = !{!255, !257}
!255 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !256)
!256 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!257 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!258 = !DILocalVariable(name: "l", arg: 1, scope: !252, file: !42, line: 118, type: !257)
!259 = !DILocation(line: 118, column: 31, scope: !252)
!260 = !DILocalVariable(name: "k", scope: !252, file: !42, line: 120, type: !11)
!261 = !DILocation(line: 120, column: 15, scope: !252)
!262 = !DILocation(line: 120, column: 39, scope: !252)
!263 = !DILocation(line: 120, column: 42, scope: !252)
!264 = !DILocation(line: 120, column: 19, scope: !252)
!265 = !DILocation(line: 121, column: 35, scope: !252)
!266 = !DILocation(line: 121, column: 38, scope: !252)
!267 = !DILocation(line: 121, column: 46, scope: !252)
!268 = !DILocation(line: 121, column: 49, scope: !252)
!269 = !DILocation(line: 121, column: 51, scope: !252)
!270 = !DILocation(line: 121, column: 12, scope: !252)
!271 = !DILocation(line: 121, column: 59, scope: !252)
!272 = !DILocation(line: 121, column: 56, scope: !252)
!273 = !DILocation(line: 121, column: 5, scope: !252)
!274 = distinct !DISubprogram(name: "verification_spin_end", scope: !151, file: !151, line: 38, type: !275, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !96}
!277 = !DILocalVariable(name: "v", arg: 1, scope: !274, file: !151, line: 38, type: !96)
!278 = !DILocation(line: 38, column: 27, scope: !274)
!279 = !DILocation(line: 41, column: 1, scope: !274)
!280 = distinct !DISubprogram(name: "twalock_acquire", scope: !42, file: !42, line: 84, type: !281, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!281 = !DISubroutineType(types: !282)
!282 = !{null, !257}
!283 = !DILocalVariable(name: "l", arg: 1, scope: !280, file: !42, line: 84, type: !257)
!284 = !DILocation(line: 84, column: 28, scope: !280)
!285 = !DILocalVariable(name: "tx", scope: !280, file: !42, line: 86, type: !11)
!286 = !DILocation(line: 86, column: 15, scope: !280)
!287 = !DILocation(line: 86, column: 43, scope: !280)
!288 = !DILocation(line: 86, column: 46, scope: !280)
!289 = !DILocation(line: 86, column: 20, scope: !280)
!290 = !DILocalVariable(name: "dx", scope: !280, file: !42, line: 87, type: !11)
!291 = !DILocation(line: 87, column: 15, scope: !280)
!292 = !DILocation(line: 87, column: 20, scope: !280)
!293 = !DILocation(line: 89, column: 9, scope: !294)
!294 = distinct !DILexicalBlock(scope: !280, file: !42, line: 89, column: 9)
!295 = !DILocation(line: 89, column: 12, scope: !294)
!296 = !DILocation(line: 89, column: 9, scope: !280)
!297 = !DILocation(line: 90, column: 9, scope: !298)
!298 = distinct !DILexicalBlock(scope: !294, file: !42, line: 89, column: 18)
!299 = !DILocation(line: 93, column: 9, scope: !300)
!300 = distinct !DILexicalBlock(scope: !280, file: !42, line: 93, column: 9)
!301 = !DILocation(line: 93, column: 12, scope: !300)
!302 = !DILocation(line: 93, column: 9, scope: !280)
!303 = !DILocation(line: 94, column: 35, scope: !304)
!304 = distinct !DILexicalBlock(scope: !300, file: !42, line: 93, column: 21)
!305 = !DILocation(line: 94, column: 38, scope: !304)
!306 = !DILocation(line: 94, column: 9, scope: !304)
!307 = !DILocation(line: 95, column: 5, scope: !304)
!308 = !DILocation(line: 96, column: 29, scope: !280)
!309 = !DILocation(line: 96, column: 32, scope: !280)
!310 = !DILocation(line: 96, column: 39, scope: !280)
!311 = !DILocation(line: 96, column: 5, scope: !280)
!312 = !DILocation(line: 97, column: 1, scope: !280)
!313 = distinct !DISubprogram(name: "release", scope: !40, file: !40, line: 23, type: !152, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!314 = !DILocalVariable(name: "tid", arg: 1, scope: !313, file: !40, line: 23, type: !11)
!315 = !DILocation(line: 23, column: 19, scope: !313)
!316 = !DILocation(line: 25, column: 5, scope: !313)
!317 = !DILocation(line: 25, column: 5, scope: !318)
!318 = distinct !DILexicalBlock(scope: !313, file: !40, line: 25, column: 5)
!319 = !DILocation(line: 25, column: 5, scope: !320)
!320 = distinct !DILexicalBlock(scope: !318, file: !40, line: 25, column: 5)
!321 = !DILocation(line: 25, column: 5, scope: !322)
!322 = distinct !DILexicalBlock(scope: !320, file: !40, line: 25, column: 5)
!323 = !DILocation(line: 26, column: 5, scope: !313)
!324 = !DILocation(line: 27, column: 1, scope: !313)
!325 = distinct !DISubprogram(name: "twalock_release", scope: !42, file: !42, line: 104, type: !281, scopeLine: 105, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!326 = !DILocalVariable(name: "l", arg: 1, scope: !325, file: !42, line: 104, type: !257)
!327 = !DILocation(line: 104, column: 28, scope: !325)
!328 = !DILocalVariable(name: "k", scope: !325, file: !42, line: 106, type: !11)
!329 = !DILocation(line: 106, column: 15, scope: !325)
!330 = !DILocation(line: 106, column: 39, scope: !325)
!331 = !DILocation(line: 106, column: 42, scope: !325)
!332 = !DILocation(line: 106, column: 19, scope: !325)
!333 = !DILocation(line: 106, column: 49, scope: !325)
!334 = !DILocation(line: 107, column: 26, scope: !325)
!335 = !DILocation(line: 107, column: 29, scope: !325)
!336 = !DILocation(line: 107, column: 36, scope: !325)
!337 = !DILocation(line: 107, column: 5, scope: !325)
!338 = !DILocation(line: 108, column: 23, scope: !325)
!339 = !DILocation(line: 108, column: 5, scope: !325)
!340 = !DILocation(line: 109, column: 1, scope: !325)
!341 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !342, file: !342, line: 186, type: !343, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!342 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!343 = !DISubroutineType(types: !344)
!344 = !{!11, !345}
!345 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!346 = !DILocalVariable(name: "a", arg: 1, scope: !341, file: !342, line: 186, type: !345)
!347 = !DILocation(line: 186, column: 33, scope: !341)
!348 = !DILocation(line: 188, column: 5, scope: !341)
!349 = !{i64 2147942260}
!350 = !DILocalVariable(name: "tmp", scope: !341, file: !342, line: 189, type: !11)
!351 = !DILocation(line: 189, column: 15, scope: !341)
!352 = !DILocation(line: 190, column: 10, scope: !341)
!353 = !DILocation(line: 190, column: 13, scope: !341)
!354 = !DILocation(line: 189, column: 32, scope: !341)
!355 = !DILocation(line: 191, column: 5, scope: !341)
!356 = !{i64 2147942306}
!357 = !DILocation(line: 192, column: 12, scope: !341)
!358 = !DILocation(line: 192, column: 5, scope: !341)
!359 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !342, file: !342, line: 1144, type: !360, scopeLine: 1145, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!360 = !DISubroutineType(types: !361)
!361 = !{!11, !345, !11, !11}
!362 = !DILocalVariable(name: "a", arg: 1, scope: !359, file: !342, line: 1144, type: !345)
!363 = !DILocation(line: 1144, column: 36, scope: !359)
!364 = !DILocalVariable(name: "e", arg: 2, scope: !359, file: !342, line: 1144, type: !11)
!365 = !DILocation(line: 1144, column: 49, scope: !359)
!366 = !DILocalVariable(name: "v", arg: 3, scope: !359, file: !342, line: 1144, type: !11)
!367 = !DILocation(line: 1144, column: 62, scope: !359)
!368 = !DILocalVariable(name: "exp", scope: !359, file: !342, line: 1146, type: !11)
!369 = !DILocation(line: 1146, column: 15, scope: !359)
!370 = !DILocation(line: 1146, column: 32, scope: !359)
!371 = !DILocation(line: 1147, column: 5, scope: !359)
!372 = !{i64 2147947724}
!373 = !DILocation(line: 1148, column: 34, scope: !359)
!374 = !DILocation(line: 1148, column: 37, scope: !359)
!375 = !DILocation(line: 1148, column: 58, scope: !359)
!376 = !DILocation(line: 1148, column: 5, scope: !359)
!377 = !DILocation(line: 1151, column: 5, scope: !359)
!378 = !{i64 2147947778}
!379 = !DILocation(line: 1152, column: 12, scope: !359)
!380 = !DILocation(line: 1152, column: 5, scope: !359)
!381 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !382, file: !382, line: 2517, type: !343, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!382 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!383 = !DILocalVariable(name: "a", arg: 1, scope: !381, file: !382, line: 2517, type: !345)
!384 = !DILocation(line: 2517, column: 36, scope: !381)
!385 = !DILocation(line: 2519, column: 34, scope: !381)
!386 = !DILocation(line: 2519, column: 12, scope: !381)
!387 = !DILocation(line: 2519, column: 5, scope: !381)
!388 = distinct !DISubprogram(name: "_twalock_acquire_slowpath", scope: !42, file: !42, line: 130, type: !389, scopeLine: 131, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!389 = !DISubroutineType(types: !390)
!390 = !{null, !257, !11}
!391 = !DILocalVariable(name: "l", arg: 1, scope: !388, file: !42, line: 130, type: !257)
!392 = !DILocation(line: 130, column: 38, scope: !388)
!393 = !DILocalVariable(name: "t", arg: 2, scope: !388, file: !42, line: 130, type: !11)
!394 = !DILocation(line: 130, column: 51, scope: !388)
!395 = !DILocalVariable(name: "at", scope: !388, file: !42, line: 132, type: !11)
!396 = !DILocation(line: 132, column: 15, scope: !388)
!397 = !DILocation(line: 132, column: 20, scope: !388)
!398 = !DILocalVariable(name: "u", scope: !388, file: !42, line: 133, type: !11)
!399 = !DILocation(line: 133, column: 15, scope: !388)
!400 = !DILocation(line: 133, column: 39, scope: !388)
!401 = !DILocation(line: 133, column: 20, scope: !388)
!402 = !DILocalVariable(name: "k", scope: !388, file: !42, line: 134, type: !11)
!403 = !DILocation(line: 134, column: 15, scope: !388)
!404 = !DILocation(line: 134, column: 40, scope: !388)
!405 = !DILocation(line: 134, column: 43, scope: !388)
!406 = !DILocation(line: 134, column: 20, scope: !388)
!407 = !DILocalVariable(name: "dx", scope: !388, file: !42, line: 135, type: !11)
!408 = !DILocation(line: 135, column: 15, scope: !388)
!409 = !DILocation(line: 135, column: 20, scope: !388)
!410 = !DILocation(line: 137, column: 5, scope: !388)
!411 = !DILocation(line: 137, column: 12, scope: !388)
!412 = !DILocation(line: 137, column: 15, scope: !388)
!413 = !DILocation(line: 138, column: 38, scope: !414)
!414 = distinct !DILexicalBlock(scope: !388, file: !42, line: 137, column: 24)
!415 = !DILocation(line: 138, column: 53, scope: !414)
!416 = !DILocation(line: 138, column: 14, scope: !414)
!417 = !DILocation(line: 138, column: 12, scope: !414)
!418 = !DILocation(line: 139, column: 14, scope: !414)
!419 = !DILocation(line: 139, column: 12, scope: !414)
!420 = distinct !{!420, !410, !421, !127}
!421 = !DILocation(line: 140, column: 5, scope: !388)
!422 = !DILocation(line: 141, column: 1, scope: !388)
!423 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !382, file: !382, line: 4390, type: !424, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!424 = !DISubroutineType(types: !425)
!425 = !{!11, !345, !11}
!426 = !DILocalVariable(name: "a", arg: 1, scope: !423, file: !382, line: 4390, type: !345)
!427 = !DILocation(line: 4390, column: 37, scope: !423)
!428 = !DILocalVariable(name: "c", arg: 2, scope: !423, file: !382, line: 4390, type: !11)
!429 = !DILocation(line: 4390, column: 50, scope: !423)
!430 = !DILocalVariable(name: "ret", scope: !423, file: !382, line: 4392, type: !11)
!431 = !DILocation(line: 4392, column: 15, scope: !423)
!432 = !DILocation(line: 4392, column: 21, scope: !423)
!433 = !DILocalVariable(name: "o", scope: !423, file: !382, line: 4393, type: !11)
!434 = !DILocation(line: 4393, column: 15, scope: !423)
!435 = !DILocation(line: 4394, column: 5, scope: !436)
!436 = distinct !DILexicalBlock(scope: !423, file: !382, line: 4394, column: 5)
!437 = !DILocation(line: 4394, column: 5, scope: !438)
!438 = distinct !DILexicalBlock(scope: !436, file: !382, line: 4394, column: 5)
!439 = !DILocation(line: 4395, column: 9, scope: !440)
!440 = distinct !DILexicalBlock(scope: !438, file: !382, line: 4394, column: 52)
!441 = !DILocation(line: 4395, column: 9, scope: !442)
!442 = distinct !DILexicalBlock(scope: !440, file: !382, line: 4395, column: 9)
!443 = !DILocation(line: 4396, column: 15, scope: !440)
!444 = !DILocation(line: 4396, column: 13, scope: !440)
!445 = !DILocation(line: 4397, column: 5, scope: !440)
!446 = distinct !{!446, !435, !447, !127}
!447 = !DILocation(line: 4397, column: 5, scope: !436)
!448 = !DILocation(line: 4398, column: 12, scope: !423)
!449 = !DILocation(line: 4398, column: 5, scope: !423)
!450 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !342, file: !342, line: 2446, type: !424, scopeLine: 2447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!451 = !DILocalVariable(name: "a", arg: 1, scope: !450, file: !342, line: 2446, type: !345)
!452 = !DILocation(line: 2446, column: 36, scope: !450)
!453 = !DILocalVariable(name: "v", arg: 2, scope: !450, file: !342, line: 2446, type: !11)
!454 = !DILocation(line: 2446, column: 49, scope: !450)
!455 = !DILocation(line: 2448, column: 5, scope: !450)
!456 = !{i64 2147954884}
!457 = !DILocalVariable(name: "tmp", scope: !450, file: !342, line: 2449, type: !11)
!458 = !DILocation(line: 2449, column: 15, scope: !450)
!459 = !DILocation(line: 2450, column: 10, scope: !450)
!460 = !DILocation(line: 2450, column: 13, scope: !450)
!461 = !DILocation(line: 2450, column: 17, scope: !450)
!462 = !DILocation(line: 2449, column: 32, scope: !450)
!463 = !DILocation(line: 2451, column: 5, scope: !450)
!464 = !{i64 2147954930}
!465 = !DILocation(line: 2452, column: 12, scope: !450)
!466 = !DILocation(line: 2452, column: 5, scope: !450)
!467 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !342, file: !342, line: 201, type: !343, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!468 = !DILocalVariable(name: "a", arg: 1, scope: !467, file: !342, line: 201, type: !345)
!469 = !DILocation(line: 201, column: 33, scope: !467)
!470 = !DILocation(line: 203, column: 5, scope: !467)
!471 = !{i64 2147942344}
!472 = !DILocalVariable(name: "tmp", scope: !467, file: !342, line: 204, type: !11)
!473 = !DILocation(line: 204, column: 15, scope: !467)
!474 = !DILocation(line: 205, column: 10, scope: !467)
!475 = !DILocation(line: 205, column: 13, scope: !467)
!476 = !DILocation(line: 204, column: 32, scope: !467)
!477 = !DILocation(line: 206, column: 5, scope: !467)
!478 = !{i64 2147942390}
!479 = !DILocation(line: 207, column: 12, scope: !467)
!480 = !DILocation(line: 207, column: 5, scope: !467)
!481 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !382, file: !382, line: 4253, type: !424, scopeLine: 4254, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!482 = !DILocalVariable(name: "a", arg: 1, scope: !481, file: !382, line: 4253, type: !345)
!483 = !DILocation(line: 4253, column: 38, scope: !481)
!484 = !DILocalVariable(name: "c", arg: 2, scope: !481, file: !382, line: 4253, type: !11)
!485 = !DILocation(line: 4253, column: 51, scope: !481)
!486 = !DILocalVariable(name: "cur", scope: !481, file: !382, line: 4255, type: !11)
!487 = !DILocation(line: 4255, column: 15, scope: !481)
!488 = !DILocation(line: 4256, column: 5, scope: !489)
!489 = distinct !DILexicalBlock(scope: !481, file: !382, line: 4256, column: 5)
!490 = !DILocation(line: 4256, column: 5, scope: !491)
!491 = distinct !DILexicalBlock(scope: !489, file: !382, line: 4256, column: 5)
!492 = !DILocation(line: 4257, column: 9, scope: !493)
!493 = distinct !DILexicalBlock(scope: !491, file: !382, line: 4256, column: 59)
!494 = !DILocation(line: 4257, column: 9, scope: !495)
!495 = distinct !DILexicalBlock(scope: !493, file: !382, line: 4257, column: 9)
!496 = !DILocation(line: 4258, column: 5, scope: !493)
!497 = distinct !{!497, !488, !498, !127}
!498 = !DILocation(line: 4258, column: 5, scope: !489)
!499 = !DILocation(line: 4259, column: 12, scope: !481)
!500 = !DILocation(line: 4259, column: 5, scope: !481)
!501 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !342, file: !342, line: 446, type: !502, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!502 = !DISubroutineType(types: !503)
!503 = !{null, !345, !11}
!504 = !DILocalVariable(name: "a", arg: 1, scope: !501, file: !342, line: 446, type: !345)
!505 = !DILocation(line: 446, column: 34, scope: !501)
!506 = !DILocalVariable(name: "v", arg: 2, scope: !501, file: !342, line: 446, type: !11)
!507 = !DILocation(line: 446, column: 47, scope: !501)
!508 = !DILocation(line: 448, column: 5, scope: !501)
!509 = !{i64 2147943772}
!510 = !DILocation(line: 449, column: 23, scope: !501)
!511 = !DILocation(line: 449, column: 26, scope: !501)
!512 = !DILocation(line: 449, column: 30, scope: !501)
!513 = !DILocation(line: 449, column: 5, scope: !501)
!514 = !DILocation(line: 450, column: 5, scope: !501)
!515 = !{i64 2147943818}
!516 = !DILocation(line: 451, column: 1, scope: !501)
!517 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !382, file: !382, line: 2946, type: !518, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!518 = !DISubroutineType(types: !519)
!519 = !{null, !345}
!520 = !DILocalVariable(name: "a", arg: 1, scope: !517, file: !382, line: 2946, type: !345)
!521 = !DILocation(line: 2946, column: 32, scope: !517)
!522 = !DILocation(line: 2948, column: 33, scope: !517)
!523 = !DILocation(line: 2948, column: 11, scope: !517)
!524 = !DILocation(line: 2949, column: 1, scope: !517)
!525 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !382, file: !382, line: 2506, type: !343, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!526 = !DILocalVariable(name: "a", arg: 1, scope: !525, file: !382, line: 2506, type: !345)
!527 = !DILocation(line: 2506, column: 36, scope: !525)
!528 = !DILocation(line: 2508, column: 34, scope: !525)
!529 = !DILocation(line: 2508, column: 12, scope: !525)
!530 = !DILocation(line: 2508, column: 5, scope: !525)
!531 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !342, file: !342, line: 2431, type: !424, scopeLine: 2432, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!532 = !DILocalVariable(name: "a", arg: 1, scope: !531, file: !342, line: 2431, type: !345)
!533 = !DILocation(line: 2431, column: 36, scope: !531)
!534 = !DILocalVariable(name: "v", arg: 2, scope: !531, file: !342, line: 2431, type: !11)
!535 = !DILocation(line: 2431, column: 49, scope: !531)
!536 = !DILocation(line: 2433, column: 5, scope: !531)
!537 = !{i64 2147954800}
!538 = !DILocalVariable(name: "tmp", scope: !531, file: !342, line: 2434, type: !11)
!539 = !DILocation(line: 2434, column: 15, scope: !531)
!540 = !DILocation(line: 2435, column: 10, scope: !531)
!541 = !DILocation(line: 2435, column: 13, scope: !531)
!542 = !DILocation(line: 2435, column: 17, scope: !531)
!543 = !DILocation(line: 2434, column: 32, scope: !531)
!544 = !DILocation(line: 2436, column: 5, scope: !531)
!545 = !{i64 2147954846}
!546 = !DILocation(line: 2437, column: 12, scope: !531)
!547 = !DILocation(line: 2437, column: 5, scope: !531)
