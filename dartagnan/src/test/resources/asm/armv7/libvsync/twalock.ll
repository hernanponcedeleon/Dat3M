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
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !24
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !29
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 0)\00", align 1, !dbg !33
@lock = dso_local global %struct.twalock_s zeroinitializer, align 4, !dbg !38
@g_vtwa_array = dso_local global [4096 x %struct.twa_counter_s] zeroinitializer, align 4, !dbg !52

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
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !84
  unreachable, !dbg !84

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !88
  %8 = icmp eq i32 %7, 3, !dbg !88
  br i1 %8, label %9, label %10, !dbg !91

9:                                                ; preds = %6
  br label %11, !dbg !91

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !88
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
    #dbg_declare(ptr %3, !107, !DIExpression(), !109)
  store i32 0, ptr %3, align 4, !dbg !109
  br label %5, !dbg !110

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !111
  %7 = icmp ult i32 %6, 3, !dbg !113
  br i1 %7, label %8, label %17, !dbg !114

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !115
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !117
  %11 = load i32, ptr %3, align 4, !dbg !118
  %12 = inttoptr i32 %11 to ptr, !dbg !119
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !120
  br label %14, !dbg !121

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !122
  %16 = add i32 %15, 1, !dbg !122
  store i32 %16, ptr %3, align 4, !dbg !122
  br label %5, !dbg !123, !llvm.loop !124

17:                                               ; preds = %5
  call void @post(), !dbg !127
    #dbg_declare(ptr %4, !128, !DIExpression(), !130)
  store i32 0, ptr %4, align 4, !dbg !130
  br label %18, !dbg !131

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !132
  %20 = icmp ult i32 %19, 3, !dbg !134
  br i1 %20, label %21, label %29, !dbg !135

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !136
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !138
  %24 = load i32, ptr %23, align 4, !dbg !138
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !139
  br label %26, !dbg !140

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !141
  %28 = add i32 %27, 1, !dbg !141
  store i32 %28, ptr %4, align 4, !dbg !141
  br label %18, !dbg !142, !llvm.loop !143

29:                                               ; preds = %18
  call void @check(), !dbg !145
  call void @fini(), !dbg !146
  ret i32 0, !dbg !147
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !148 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !151, !DIExpression(), !152)
    #dbg_declare(ptr %3, !153, !DIExpression(), !154)
  %7 = load ptr, ptr %2, align 4, !dbg !155
  %8 = ptrtoint ptr %7 to i32, !dbg !156
  store i32 %8, ptr %3, align 4, !dbg !154
    #dbg_declare(ptr %4, !157, !DIExpression(), !159)
  store i32 0, ptr %4, align 4, !dbg !159
  br label %9, !dbg !160

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !161
  %11 = icmp eq i32 %10, 0, !dbg !163
  br i1 %11, label %21, label %12, !dbg !164

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !165
  %14 = icmp eq i32 %13, 1, !dbg !165
  br i1 %14, label %15, label %19, !dbg !165

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !165
  %17 = add i32 %16, 1, !dbg !165
  %18 = icmp ult i32 %17, 1, !dbg !165
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !166
  br label %21, !dbg !164

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !167

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !168, !DIExpression(), !171)
  store i32 0, ptr %5, align 4, !dbg !171
  br label %24, !dbg !172

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !173
  %26 = icmp eq i32 %25, 0, !dbg !175
  br i1 %26, label %36, label %27, !dbg !176

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !177
  %29 = icmp eq i32 %28, 1, !dbg !177
  br i1 %29, label %30, label %34, !dbg !177

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !177
  %32 = add i32 %31, 1, !dbg !177
  %33 = icmp ult i32 %32, 1, !dbg !177
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !178
  br label %36, !dbg !176

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !179

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !180
  call void @acquire(i32 noundef %39), !dbg !182
  call void @cs(), !dbg !183
  br label %40, !dbg !184

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !185
  %42 = add nsw i32 %41, 1, !dbg !185
  store i32 %42, ptr %5, align 4, !dbg !185
  br label %24, !dbg !186, !llvm.loop !187

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !189, !DIExpression(), !191)
  store i32 0, ptr %6, align 4, !dbg !191
  br label %44, !dbg !192

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !193
  %46 = icmp eq i32 %45, 0, !dbg !195
  br i1 %46, label %56, label %47, !dbg !196

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !197
  %49 = icmp eq i32 %48, 1, !dbg !197
  br i1 %49, label %50, label %54, !dbg !197

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !197
  %52 = add i32 %51, 1, !dbg !197
  %53 = icmp ult i32 %52, 1, !dbg !197
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !198
  br label %56, !dbg !196

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !199

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !200
  call void @release(i32 noundef %59), !dbg !202
  br label %60, !dbg !203

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !204
  %62 = add nsw i32 %61, 1, !dbg !204
  store i32 %62, ptr %6, align 4, !dbg !204
  br label %44, !dbg !205, !llvm.loop !206

63:                                               ; preds = %56
  br label %64, !dbg !208

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !209
  %66 = add nsw i32 %65, 1, !dbg !209
  store i32 %66, ptr %4, align 4, !dbg !209
  br label %9, !dbg !210, !llvm.loop !211

67:                                               ; preds = %21
  ret ptr null, !dbg !213
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !214 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !217, !DIExpression(), !218)
  %4 = load i32, ptr %2, align 4, !dbg !219
  %5 = icmp eq i32 %4, 2, !dbg !221
  br i1 %5, label %6, label %11, !dbg !222

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !223, !DIExpression(), !227)
  %7 = call zeroext i1 @twalock_tryacquire(ptr noundef @lock), !dbg !228
  %8 = zext i1 %7 to i8, !dbg !227
  store i8 %8, ptr %3, align 1, !dbg !227
  %9 = load i8, ptr %3, align 1, !dbg !229
  %10 = trunc i8 %9 to i1, !dbg !229
  call void @verification_assume(i1 noundef zeroext %10), !dbg !230
  br label %12, !dbg !231

11:                                               ; preds = %1
  call void @twalock_acquire(ptr noundef @lock), !dbg !232
  br label %12

12:                                               ; preds = %11, %6
  ret void, !dbg !234
}

; Function Attrs: noinline nounwind optnone
define internal zeroext i1 @twalock_tryacquire(ptr noundef %0) #0 !dbg !235 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !239, !DIExpression(), !240)
    #dbg_declare(ptr %3, !241, !DIExpression(), !242)
  %4 = load ptr, ptr %2, align 4, !dbg !243
  %5 = getelementptr inbounds %struct.twalock_s, ptr %4, i32 0, i32 1, !dbg !244
  %6 = call i32 @vatomic32_read_acq(ptr noundef %5), !dbg !245
  store i32 %6, ptr %3, align 4, !dbg !242
  %7 = load ptr, ptr %2, align 4, !dbg !246
  %8 = getelementptr inbounds %struct.twalock_s, ptr %7, i32 0, i32 0, !dbg !247
  %9 = load i32, ptr %3, align 4, !dbg !248
  %10 = load i32, ptr %3, align 4, !dbg !249
  %11 = add i32 %10, 1, !dbg !250
  %12 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %8, i32 noundef %9, i32 noundef %11), !dbg !251
  %13 = load i32, ptr %3, align 4, !dbg !252
  %14 = icmp eq i32 %12, %13, !dbg !253
  ret i1 %14, !dbg !254
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_assume(i1 noundef zeroext %0) #0 !dbg !255 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !259, !DIExpression(), !260)
  %4 = load i8, ptr %2, align 1, !dbg !261
  %5 = trunc i8 %4 to i1, !dbg !261
  %6 = zext i1 %5 to i32, !dbg !261
  call void @__VERIFIER_assume(i32 noundef %6), !dbg !262
  ret void, !dbg !263
}

; Function Attrs: noinline nounwind optnone
define internal void @twalock_acquire(ptr noundef %0) #0 !dbg !264 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !267, !DIExpression(), !268)
    #dbg_declare(ptr %3, !269, !DIExpression(), !270)
  %5 = load ptr, ptr %2, align 4, !dbg !271
  %6 = getelementptr inbounds %struct.twalock_s, ptr %5, i32 0, i32 0, !dbg !272
  %7 = call i32 @vatomic32_get_inc_rlx(ptr noundef %6), !dbg !273
  store i32 %7, ptr %3, align 4, !dbg !270
    #dbg_declare(ptr %4, !274, !DIExpression(), !275)
  %8 = load i32, ptr %3, align 4, !dbg !276
  %9 = load ptr, ptr %2, align 4, !dbg !276
  %10 = getelementptr inbounds %struct.twalock_s, ptr %9, i32 0, i32 1, !dbg !276
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !276
  %12 = sub i32 %8, %11, !dbg !276
  store i32 %12, ptr %4, align 4, !dbg !275
  %13 = load i32, ptr %4, align 4, !dbg !277
  %14 = icmp eq i32 %13, 0, !dbg !279
  br i1 %14, label %15, label %16, !dbg !280

15:                                               ; preds = %1
  br label %27, !dbg !281

16:                                               ; preds = %1
  %17 = load i32, ptr %4, align 4, !dbg !283
  %18 = icmp ugt i32 %17, 1, !dbg !285
  br i1 %18, label %19, label %22, !dbg !286

19:                                               ; preds = %16
  %20 = load ptr, ptr %2, align 4, !dbg !287
  %21 = load i32, ptr %3, align 4, !dbg !289
  call void @_twalock_acquire_slowpath(ptr noundef %20, i32 noundef %21), !dbg !290
  br label %22, !dbg !291

22:                                               ; preds = %19, %16
  %23 = load ptr, ptr %2, align 4, !dbg !292
  %24 = getelementptr inbounds %struct.twalock_s, ptr %23, i32 0, i32 1, !dbg !293
  %25 = load i32, ptr %3, align 4, !dbg !294
  %26 = call i32 @vatomic32_await_eq_acq(ptr noundef %24, i32 noundef %25), !dbg !295
  br label %27, !dbg !296

27:                                               ; preds = %22, %15
  ret void, !dbg !296
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !297 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !298, !DIExpression(), !299)
  br label %3, !dbg !300

3:                                                ; preds = %1
  br label %4, !dbg !301

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !303
  br label %6, !dbg !303

6:                                                ; preds = %4
  br label %7, !dbg !305

7:                                                ; preds = %6
  br label %8, !dbg !303

8:                                                ; preds = %7
  br label %9, !dbg !301

9:                                                ; preds = %8
  call void @twalock_release(ptr noundef @lock), !dbg !307
  ret void, !dbg !308
}

; Function Attrs: noinline nounwind optnone
define internal void @twalock_release(ptr noundef %0) #0 !dbg !309 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !310, !DIExpression(), !311)
    #dbg_declare(ptr %3, !312, !DIExpression(), !313)
  %4 = load ptr, ptr %2, align 4, !dbg !314
  %5 = getelementptr inbounds %struct.twalock_s, ptr %4, i32 0, i32 1, !dbg !315
  %6 = call i32 @vatomic32_read_rlx(ptr noundef %5), !dbg !316
  %7 = add i32 %6, 1, !dbg !317
  store i32 %7, ptr %3, align 4, !dbg !313
  %8 = load ptr, ptr %2, align 4, !dbg !318
  %9 = getelementptr inbounds %struct.twalock_s, ptr %8, i32 0, i32 1, !dbg !319
  %10 = load i32, ptr %3, align 4, !dbg !320
  call void @vatomic32_write_rel(ptr noundef %9, i32 noundef %10), !dbg !321
  %11 = load i32, ptr %3, align 4, !dbg !322
  %12 = add i32 %11, 1, !dbg !322
  %13 = urem i32 %12, 4096, !dbg !322
  %14 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @g_vtwa_array, i32 0, i32 %13, !dbg !322
  %15 = getelementptr inbounds %struct.twa_counter_s, ptr %14, i32 0, i32 0, !dbg !322
  call void @vatomic32_inc_rel(ptr noundef %15), !dbg !323
  ret void, !dbg !324
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !325 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !331, !DIExpression(), !332)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !333, !srcloc !334
    #dbg_declare(ptr %3, !335, !DIExpression(), !336)
  %5 = load ptr, ptr %2, align 4, !dbg !337
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !338
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !339
  store i32 %7, ptr %4, align 4, !dbg !339
  %8 = load i32, ptr %4, align 4, !dbg !339
  store i32 %8, ptr %3, align 4, !dbg !336
  call void asm sideeffect "", "~{memory}"() #5, !dbg !340, !srcloc !341
  %9 = load i32, ptr %3, align 4, !dbg !342
  ret i32 %9, !dbg !343
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !344 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !348, !DIExpression(), !349)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !350, !DIExpression(), !351)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !352, !DIExpression(), !353)
    #dbg_declare(ptr %7, !354, !DIExpression(), !355)
  %10 = load i32, ptr %5, align 4, !dbg !356
  store i32 %10, ptr %7, align 4, !dbg !355
  call void asm sideeffect "", "~{memory}"() #5, !dbg !357, !srcloc !358
  %11 = load ptr, ptr %4, align 4, !dbg !359
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !360
  %13 = load i32, ptr %6, align 4, !dbg !361
  store i32 %13, ptr %8, align 4, !dbg !362
  %14 = load i32, ptr %7, align 4, !dbg !362
  %15 = load i32, ptr %8, align 4, !dbg !362
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 monotonic monotonic, align 4, !dbg !362
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !362
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !362
  br i1 %18, label %20, label %19, !dbg !362

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !362
  br label %20, !dbg !362

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !362
  store i8 %21, ptr %9, align 1, !dbg !362
  %22 = load i8, ptr %9, align 1, !dbg !362
  %23 = trunc i8 %22 to i1, !dbg !362
  call void asm sideeffect "", "~{memory}"() #5, !dbg !363, !srcloc !364
  %24 = load i32, ptr %7, align 4, !dbg !365
  ret i32 %24, !dbg !366
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !367 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !371, !DIExpression(), !372)
  %3 = load ptr, ptr %2, align 4, !dbg !373
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !374
  ret i32 %4, !dbg !375
}

; Function Attrs: noinline nounwind optnone
define internal void @_twalock_acquire_slowpath(ptr noundef %0, i32 noundef %1) #0 !dbg !376 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !379, !DIExpression(), !380)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !381, !DIExpression(), !382)
    #dbg_declare(ptr %5, !383, !DIExpression(), !384)
  %9 = load i32, ptr %4, align 4, !dbg !385
  %10 = urem i32 %9, 4096, !dbg !385
  store i32 %10, ptr %5, align 4, !dbg !384
    #dbg_declare(ptr %6, !386, !DIExpression(), !387)
  %11 = load i32, ptr %5, align 4, !dbg !388
  %12 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @g_vtwa_array, i32 0, i32 %11, !dbg !388
  %13 = getelementptr inbounds %struct.twa_counter_s, ptr %12, i32 0, i32 0, !dbg !388
  %14 = call i32 @vatomic32_read_acq(ptr noundef %13), !dbg !389
  store i32 %14, ptr %6, align 4, !dbg !387
    #dbg_declare(ptr %7, !390, !DIExpression(), !391)
  %15 = load ptr, ptr %3, align 4, !dbg !392
  %16 = getelementptr inbounds %struct.twalock_s, ptr %15, i32 0, i32 1, !dbg !393
  %17 = call i32 @vatomic32_read_rlx(ptr noundef %16), !dbg !394
  store i32 %17, ptr %7, align 4, !dbg !391
    #dbg_declare(ptr %8, !395, !DIExpression(), !396)
  %18 = load i32, ptr %4, align 4, !dbg !397
  %19 = load i32, ptr %7, align 4, !dbg !397
  %20 = sub i32 %18, %19, !dbg !397
  store i32 %20, ptr %8, align 4, !dbg !396
  br label %21, !dbg !398

21:                                               ; preds = %24, %2
  %22 = load i32, ptr %8, align 4, !dbg !399
  %23 = icmp ugt i32 %22, 1, !dbg !400
  br i1 %23, label %24, label %35, !dbg !398

24:                                               ; preds = %21
  %25 = load i32, ptr %5, align 4, !dbg !401
  %26 = getelementptr inbounds [4096 x %struct.twa_counter_s], ptr @g_vtwa_array, i32 0, i32 %25, !dbg !401
  %27 = getelementptr inbounds %struct.twa_counter_s, ptr %26, i32 0, i32 0, !dbg !401
  %28 = load i32, ptr %6, align 4, !dbg !403
  %29 = call i32 @vatomic32_await_neq_acq(ptr noundef %27, i32 noundef %28), !dbg !404
  store i32 %29, ptr %6, align 4, !dbg !405
  %30 = load i32, ptr %4, align 4, !dbg !406
  %31 = load ptr, ptr %3, align 4, !dbg !406
  %32 = getelementptr inbounds %struct.twalock_s, ptr %31, i32 0, i32 1, !dbg !406
  %33 = call i32 @vatomic32_read_rlx(ptr noundef %32), !dbg !406
  %34 = sub i32 %30, %33, !dbg !406
  store i32 %34, ptr %8, align 4, !dbg !407
  br label %21, !dbg !398, !llvm.loop !408

35:                                               ; preds = %21
  ret void, !dbg !410
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !411 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !414, !DIExpression(), !415)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !416, !DIExpression(), !417)
    #dbg_declare(ptr %5, !418, !DIExpression(), !419)
  %8 = load i32, ptr %4, align 4, !dbg !420
  store i32 %8, ptr %5, align 4, !dbg !419
    #dbg_declare(ptr %6, !421, !DIExpression(), !422)
  store i32 0, ptr %6, align 4, !dbg !422
    #dbg_declare(ptr %7, !423, !DIExpression(), !425)
  store i32 0, ptr %7, align 4, !dbg !425
  br label %9, !dbg !425

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !426
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !426
  store i32 %11, ptr %6, align 4, !dbg !426
  %12 = load i32, ptr %4, align 4, !dbg !426
  %13 = icmp ne i32 %11, %12, !dbg !426
  %14 = zext i1 %13 to i32, !dbg !426
  store i32 %14, ptr %7, align 4, !dbg !426
  %15 = load i32, ptr %7, align 4, !dbg !426
  %16 = icmp ne i32 %15, 0, !dbg !425
  br i1 %16, label %17, label %21, !dbg !425

17:                                               ; preds = %9
  br label %18, !dbg !428

18:                                               ; preds = %17
  br label %19, !dbg !430

19:                                               ; preds = %18
  %20 = load i32, ptr %6, align 4, !dbg !432
  store i32 %20, ptr %5, align 4, !dbg !433
  br label %9, !dbg !426, !llvm.loop !434

21:                                               ; preds = %9
  %22 = load i32, ptr %5, align 4, !dbg !436
  ret i32 %22, !dbg !437
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !438 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !441, !DIExpression(), !442)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !443, !DIExpression(), !444)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !445, !srcloc !446
    #dbg_declare(ptr %5, !447, !DIExpression(), !448)
  %8 = load ptr, ptr %3, align 4, !dbg !449
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !450
  %10 = load i32, ptr %4, align 4, !dbg !451
  store i32 %10, ptr %6, align 4, !dbg !452
  %11 = load i32, ptr %6, align 4, !dbg !452
  %12 = atomicrmw add ptr %9, i32 %11 monotonic, align 4, !dbg !452
  store i32 %12, ptr %7, align 4, !dbg !452
  %13 = load i32, ptr %7, align 4, !dbg !452
  store i32 %13, ptr %5, align 4, !dbg !448
  call void asm sideeffect "", "~{memory}"() #5, !dbg !453, !srcloc !454
  %14 = load i32, ptr %5, align 4, !dbg !455
  ret i32 %14, !dbg !456
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !457 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !458, !DIExpression(), !459)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !460, !srcloc !461
    #dbg_declare(ptr %3, !462, !DIExpression(), !463)
  %5 = load ptr, ptr %2, align 4, !dbg !464
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !465
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !466
  store i32 %7, ptr %4, align 4, !dbg !466
  %8 = load i32, ptr %4, align 4, !dbg !466
  store i32 %8, ptr %3, align 4, !dbg !463
  call void asm sideeffect "", "~{memory}"() #5, !dbg !467, !srcloc !468
  %9 = load i32, ptr %3, align 4, !dbg !469
  ret i32 %9, !dbg !470
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !471 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !472, !DIExpression(), !473)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !474, !DIExpression(), !475)
    #dbg_declare(ptr %5, !476, !DIExpression(), !477)
  store i32 0, ptr %5, align 4, !dbg !477
    #dbg_declare(ptr %6, !478, !DIExpression(), !480)
  store i32 0, ptr %6, align 4, !dbg !480
  br label %7, !dbg !480

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !481
  %9 = call i32 @vatomic32_read_acq(ptr noundef %8), !dbg !481
  store i32 %9, ptr %5, align 4, !dbg !481
  %10 = load i32, ptr %5, align 4, !dbg !481
  %11 = load i32, ptr %4, align 4, !dbg !481
  %12 = icmp eq i32 %10, %11, !dbg !481
  %13 = zext i1 %12 to i32, !dbg !481
  store i32 %13, ptr %6, align 4, !dbg !481
  %14 = load i32, ptr %6, align 4, !dbg !481
  %15 = icmp ne i32 %14, 0, !dbg !480
  br i1 %15, label %16, label %19, !dbg !480

16:                                               ; preds = %7
  br label %17, !dbg !483

17:                                               ; preds = %16
  br label %18, !dbg !485

18:                                               ; preds = %17
  br label %7, !dbg !481, !llvm.loop !487

19:                                               ; preds = %7
  %20 = load i32, ptr %5, align 4, !dbg !489
  ret i32 %20, !dbg !490
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !491 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !494, !DIExpression(), !495)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !496, !DIExpression(), !497)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !498, !srcloc !499
  %6 = load ptr, ptr %3, align 4, !dbg !500
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !501
  %8 = load i32, ptr %4, align 4, !dbg !502
  store i32 %8, ptr %5, align 4, !dbg !503
  %9 = load i32, ptr %5, align 4, !dbg !503
  store atomic i32 %9, ptr %7 release, align 4, !dbg !503
  call void asm sideeffect "", "~{memory}"() #5, !dbg !504, !srcloc !505
  ret void, !dbg !506
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !507 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !510, !DIExpression(), !511)
  %3 = load ptr, ptr %2, align 4, !dbg !512
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !513
  ret void, !dbg !514
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !515 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !516, !DIExpression(), !517)
  %3 = load ptr, ptr %2, align 4, !dbg !518
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !519
  ret i32 %4, !dbg !520
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !521 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !522, !DIExpression(), !523)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !524, !DIExpression(), !525)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !526, !srcloc !527
    #dbg_declare(ptr %5, !528, !DIExpression(), !529)
  %8 = load ptr, ptr %3, align 4, !dbg !530
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !531
  %10 = load i32, ptr %4, align 4, !dbg !532
  store i32 %10, ptr %6, align 4, !dbg !533
  %11 = load i32, ptr %6, align 4, !dbg !533
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !533
  store i32 %12, ptr %7, align 4, !dbg !533
  %13 = load i32, ptr %7, align 4, !dbg !533
  store i32 %13, ptr %5, align 4, !dbg !529
  call void asm sideeffect "", "~{memory}"() #5, !dbg !534, !srcloc !535
  %14 = load i32, ptr %5, align 4, !dbg !536
  ret i32 %14, !dbg !537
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !19, line: 105, type: !11, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !16, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/twalock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "846d5f6ae07ec29117041002a0d05a29")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !12)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !13, line: 26, baseType: !14)
!13 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !15, line: 42, baseType: !10)
!15 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!16 = !{!17, !24, !29, !33, !38, !52, !0, !61}
!17 = !DIGlobalVariableExpression(var: !18, expr: !DIExpression())
!18 = distinct !DIGlobalVariable(scope: null, file: !19, line: 117, type: !20, isLocal: true, isDefinition: true)
!19 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!20 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 136, elements: !22)
!21 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!22 = !{!23}
!23 = !DISubrange(count: 17)
!24 = !DIGlobalVariableExpression(var: !25, expr: !DIExpression())
!25 = distinct !DIGlobalVariable(scope: null, file: !19, line: 117, type: !26, isLocal: true, isDefinition: true)
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 408, elements: !27)
!27 = !{!28}
!28 = !DISubrange(count: 51)
!29 = !DIGlobalVariableExpression(var: !30, expr: !DIExpression())
!30 = distinct !DIGlobalVariable(scope: null, file: !19, line: 117, type: !31, isLocal: true, isDefinition: true)
!31 = !DICompositeType(tag: DW_TAG_array_type, baseType: !32, size: 136, elements: !22)
!32 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !21)
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !19, line: 118, type: !35, isLocal: true, isDefinition: true)
!35 = !DICompositeType(tag: DW_TAG_array_type, baseType: !21, size: 176, elements: !36)
!36 = !{!37}
!37 = !DISubrange(count: 22)
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !40, line: 10, type: !41, isLocal: false, isDefinition: true)
!40 = !DIFile(filename: "libvsync/test/spinlock/twalock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "846d5f6ae07ec29117041002a0d05a29")
!41 = !DIDerivedType(tag: DW_TAG_typedef, name: "twalock_t", file: !42, line: 56, baseType: !43)
!42 = !DIFile(filename: "libvsync/include/vsync/spinlock/twalock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "dd9cdbadae5c5b66ad80efa91fa13399")
!43 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "twalock_s", file: !42, line: 53, size: 64, elements: !44)
!44 = !{!45, !51}
!45 = !DIDerivedType(tag: DW_TAG_member, name: "ticket", scope: !43, file: !42, line: 54, baseType: !46, size: 32, align: 32)
!46 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !47, line: 35, baseType: !48)
!47 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !47, line: 33, size: 32, align: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !48, file: !47, line: 34, baseType: !11, size: 32)
!51 = !DIDerivedType(tag: DW_TAG_member, name: "grant", scope: !43, file: !42, line: 55, baseType: !46, size: 32, align: 32, offset: 32)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(name: "g_vtwa_array", scope: !2, file: !40, line: 9, type: !54, isLocal: false, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 131072, elements: !59)
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "twa_counter_t", file: !42, line: 37, baseType: !56)
!56 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "twa_counter_s", file: !42, line: 35, size: 32, elements: !57)
!57 = !{!58}
!58 = !DIDerivedType(tag: DW_TAG_member, name: "val", scope: !56, file: !42, line: 36, baseType: !46, size: 32, align: 32)
!59 = !{!60}
!60 = !DISubrange(count: 4096)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !19, line: 106, type: !11, isLocal: true, isDefinition: true)
!63 = !{i32 7, !"Dwarf Version", i32 5}
!64 = !{i32 2, !"Debug Info Version", i32 3}
!65 = !{i32 1, !"wchar_size", i32 4}
!66 = !{i32 1, !"min_enum_size", i32 4}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"PIE Level", i32 2}
!69 = !{i32 7, !"frame-pointer", i32 2}
!70 = !{!"Debian clang version 19.1.7 (3+b1)"}
!71 = distinct !DISubprogram(name: "init", scope: !19, file: !19, line: 73, type: !72, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!72 = !DISubroutineType(types: !73)
!73 = !{null}
!74 = !DILocation(line: 75, column: 1, scope: !71)
!75 = distinct !DISubprogram(name: "post", scope: !19, file: !19, line: 82, type: !72, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!76 = !DILocation(line: 84, column: 1, scope: !75)
!77 = distinct !DISubprogram(name: "fini", scope: !19, file: !19, line: 91, type: !72, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DILocation(line: 93, column: 1, scope: !77)
!79 = distinct !DISubprogram(name: "cs", scope: !19, file: !19, line: 109, type: !72, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!80 = !DILocation(line: 111, column: 11, scope: !79)
!81 = !DILocation(line: 112, column: 11, scope: !79)
!82 = !DILocation(line: 113, column: 1, scope: !79)
!83 = distinct !DISubprogram(name: "check", scope: !19, file: !19, line: 115, type: !72, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 117, column: 5, scope: !85)
!85 = distinct !DILexicalBlock(scope: !86, file: !19, line: 117, column: 5)
!86 = distinct !DILexicalBlock(scope: !83, file: !19, line: 117, column: 5)
!87 = !DILocation(line: 117, column: 5, scope: !86)
!88 = !DILocation(line: 118, column: 5, scope: !89)
!89 = distinct !DILexicalBlock(scope: !90, file: !19, line: 118, column: 5)
!90 = distinct !DILexicalBlock(scope: !83, file: !19, line: 118, column: 5)
!91 = !DILocation(line: 118, column: 5, scope: !90)
!92 = !DILocation(line: 119, column: 1, scope: !83)
!93 = distinct !DISubprogram(name: "main", scope: !19, file: !19, line: 145, type: !94, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!94 = !DISubroutineType(types: !95)
!95 = !{!96}
!96 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!97 = !{}
!98 = !DILocalVariable(name: "t", scope: !93, file: !19, line: 147, type: !99)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !100, size: 96, elements: !103)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !101, line: 27, baseType: !102)
!101 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!102 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!103 = !{!104}
!104 = !DISubrange(count: 3)
!105 = !DILocation(line: 147, column: 15, scope: !93)
!106 = !DILocation(line: 154, column: 5, scope: !93)
!107 = !DILocalVariable(name: "i", scope: !108, file: !19, line: 156, type: !6)
!108 = distinct !DILexicalBlock(scope: !93, file: !19, line: 156, column: 5)
!109 = !DILocation(line: 156, column: 21, scope: !108)
!110 = !DILocation(line: 156, column: 10, scope: !108)
!111 = !DILocation(line: 156, column: 28, scope: !112)
!112 = distinct !DILexicalBlock(scope: !108, file: !19, line: 156, column: 5)
!113 = !DILocation(line: 156, column: 30, scope: !112)
!114 = !DILocation(line: 156, column: 5, scope: !108)
!115 = !DILocation(line: 157, column: 33, scope: !116)
!116 = distinct !DILexicalBlock(scope: !112, file: !19, line: 156, column: 47)
!117 = !DILocation(line: 157, column: 31, scope: !116)
!118 = !DILocation(line: 157, column: 53, scope: !116)
!119 = !DILocation(line: 157, column: 45, scope: !116)
!120 = !DILocation(line: 157, column: 15, scope: !116)
!121 = !DILocation(line: 158, column: 5, scope: !116)
!122 = !DILocation(line: 156, column: 43, scope: !112)
!123 = !DILocation(line: 156, column: 5, scope: !112)
!124 = distinct !{!124, !114, !125, !126}
!125 = !DILocation(line: 158, column: 5, scope: !108)
!126 = !{!"llvm.loop.mustprogress"}
!127 = !DILocation(line: 160, column: 5, scope: !93)
!128 = !DILocalVariable(name: "i", scope: !129, file: !19, line: 162, type: !6)
!129 = distinct !DILexicalBlock(scope: !93, file: !19, line: 162, column: 5)
!130 = !DILocation(line: 162, column: 21, scope: !129)
!131 = !DILocation(line: 162, column: 10, scope: !129)
!132 = !DILocation(line: 162, column: 28, scope: !133)
!133 = distinct !DILexicalBlock(scope: !129, file: !19, line: 162, column: 5)
!134 = !DILocation(line: 162, column: 30, scope: !133)
!135 = !DILocation(line: 162, column: 5, scope: !129)
!136 = !DILocation(line: 163, column: 30, scope: !137)
!137 = distinct !DILexicalBlock(scope: !133, file: !19, line: 162, column: 47)
!138 = !DILocation(line: 163, column: 28, scope: !137)
!139 = !DILocation(line: 163, column: 15, scope: !137)
!140 = !DILocation(line: 164, column: 5, scope: !137)
!141 = !DILocation(line: 162, column: 43, scope: !133)
!142 = !DILocation(line: 162, column: 5, scope: !133)
!143 = distinct !{!143, !135, !144, !126}
!144 = !DILocation(line: 164, column: 5, scope: !129)
!145 = !DILocation(line: 171, column: 5, scope: !93)
!146 = !DILocation(line: 172, column: 5, scope: !93)
!147 = !DILocation(line: 174, column: 5, scope: !93)
!148 = distinct !DISubprogram(name: "run", scope: !19, file: !19, line: 123, type: !149, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!149 = !DISubroutineType(types: !150)
!150 = !{!5, !5}
!151 = !DILocalVariable(name: "arg", arg: 1, scope: !148, file: !19, line: 123, type: !5)
!152 = !DILocation(line: 123, column: 11, scope: !148)
!153 = !DILocalVariable(name: "tid", scope: !148, file: !19, line: 125, type: !11)
!154 = !DILocation(line: 125, column: 15, scope: !148)
!155 = !DILocation(line: 125, column: 33, scope: !148)
!156 = !DILocation(line: 125, column: 21, scope: !148)
!157 = !DILocalVariable(name: "i", scope: !158, file: !19, line: 129, type: !96)
!158 = distinct !DILexicalBlock(scope: !148, file: !19, line: 129, column: 5)
!159 = !DILocation(line: 129, column: 14, scope: !158)
!160 = !DILocation(line: 129, column: 10, scope: !158)
!161 = !DILocation(line: 129, column: 21, scope: !162)
!162 = distinct !DILexicalBlock(scope: !158, file: !19, line: 129, column: 5)
!163 = !DILocation(line: 129, column: 23, scope: !162)
!164 = !DILocation(line: 129, column: 28, scope: !162)
!165 = !DILocation(line: 129, column: 31, scope: !162)
!166 = !DILocation(line: 0, scope: !162)
!167 = !DILocation(line: 129, column: 5, scope: !158)
!168 = !DILocalVariable(name: "j", scope: !169, file: !19, line: 133, type: !96)
!169 = distinct !DILexicalBlock(scope: !170, file: !19, line: 133, column: 9)
!170 = distinct !DILexicalBlock(scope: !162, file: !19, line: 129, column: 63)
!171 = !DILocation(line: 133, column: 18, scope: !169)
!172 = !DILocation(line: 133, column: 14, scope: !169)
!173 = !DILocation(line: 133, column: 25, scope: !174)
!174 = distinct !DILexicalBlock(scope: !169, file: !19, line: 133, column: 9)
!175 = !DILocation(line: 133, column: 27, scope: !174)
!176 = !DILocation(line: 133, column: 32, scope: !174)
!177 = !DILocation(line: 133, column: 35, scope: !174)
!178 = !DILocation(line: 0, scope: !174)
!179 = !DILocation(line: 133, column: 9, scope: !169)
!180 = !DILocation(line: 134, column: 21, scope: !181)
!181 = distinct !DILexicalBlock(scope: !174, file: !19, line: 133, column: 67)
!182 = !DILocation(line: 134, column: 13, scope: !181)
!183 = !DILocation(line: 135, column: 13, scope: !181)
!184 = !DILocation(line: 136, column: 9, scope: !181)
!185 = !DILocation(line: 133, column: 63, scope: !174)
!186 = !DILocation(line: 133, column: 9, scope: !174)
!187 = distinct !{!187, !179, !188, !126}
!188 = !DILocation(line: 136, column: 9, scope: !169)
!189 = !DILocalVariable(name: "j", scope: !190, file: !19, line: 137, type: !96)
!190 = distinct !DILexicalBlock(scope: !170, file: !19, line: 137, column: 9)
!191 = !DILocation(line: 137, column: 18, scope: !190)
!192 = !DILocation(line: 137, column: 14, scope: !190)
!193 = !DILocation(line: 137, column: 25, scope: !194)
!194 = distinct !DILexicalBlock(scope: !190, file: !19, line: 137, column: 9)
!195 = !DILocation(line: 137, column: 27, scope: !194)
!196 = !DILocation(line: 137, column: 32, scope: !194)
!197 = !DILocation(line: 137, column: 35, scope: !194)
!198 = !DILocation(line: 0, scope: !194)
!199 = !DILocation(line: 137, column: 9, scope: !190)
!200 = !DILocation(line: 138, column: 21, scope: !201)
!201 = distinct !DILexicalBlock(scope: !194, file: !19, line: 137, column: 67)
!202 = !DILocation(line: 138, column: 13, scope: !201)
!203 = !DILocation(line: 139, column: 9, scope: !201)
!204 = !DILocation(line: 137, column: 63, scope: !194)
!205 = !DILocation(line: 137, column: 9, scope: !194)
!206 = distinct !{!206, !199, !207, !126}
!207 = !DILocation(line: 139, column: 9, scope: !190)
!208 = !DILocation(line: 140, column: 5, scope: !170)
!209 = !DILocation(line: 129, column: 59, scope: !162)
!210 = !DILocation(line: 129, column: 5, scope: !162)
!211 = distinct !{!211, !167, !212, !126}
!212 = !DILocation(line: 140, column: 5, scope: !158)
!213 = !DILocation(line: 141, column: 5, scope: !148)
!214 = distinct !DISubprogram(name: "acquire", scope: !40, file: !40, line: 13, type: !215, scopeLine: 14, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!215 = !DISubroutineType(types: !216)
!216 = !{null, !11}
!217 = !DILocalVariable(name: "tid", arg: 1, scope: !214, file: !40, line: 13, type: !11)
!218 = !DILocation(line: 13, column: 19, scope: !214)
!219 = !DILocation(line: 15, column: 9, scope: !220)
!220 = distinct !DILexicalBlock(scope: !214, file: !40, line: 15, column: 9)
!221 = !DILocation(line: 15, column: 13, scope: !220)
!222 = !DILocation(line: 15, column: 9, scope: !214)
!223 = !DILocalVariable(name: "acquired", scope: !224, file: !40, line: 17, type: !225)
!224 = distinct !DILexicalBlock(scope: !220, file: !40, line: 15, column: 30)
!225 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !226)
!226 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!227 = !DILocation(line: 17, column: 17, scope: !224)
!228 = !DILocation(line: 17, column: 28, scope: !224)
!229 = !DILocation(line: 18, column: 29, scope: !224)
!230 = !DILocation(line: 18, column: 9, scope: !224)
!231 = !DILocation(line: 22, column: 5, scope: !224)
!232 = !DILocation(line: 23, column: 9, scope: !233)
!233 = distinct !DILexicalBlock(scope: !220, file: !40, line: 22, column: 12)
!234 = !DILocation(line: 25, column: 1, scope: !214)
!235 = distinct !DISubprogram(name: "twalock_tryacquire", scope: !42, file: !42, line: 117, type: !236, scopeLine: 118, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!236 = !DISubroutineType(types: !237)
!237 = !{!225, !238}
!238 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !41, size: 32)
!239 = !DILocalVariable(name: "l", arg: 1, scope: !235, file: !42, line: 117, type: !238)
!240 = !DILocation(line: 117, column: 31, scope: !235)
!241 = !DILocalVariable(name: "k", scope: !235, file: !42, line: 119, type: !11)
!242 = !DILocation(line: 119, column: 15, scope: !235)
!243 = !DILocation(line: 119, column: 39, scope: !235)
!244 = !DILocation(line: 119, column: 42, scope: !235)
!245 = !DILocation(line: 119, column: 19, scope: !235)
!246 = !DILocation(line: 120, column: 35, scope: !235)
!247 = !DILocation(line: 120, column: 38, scope: !235)
!248 = !DILocation(line: 120, column: 46, scope: !235)
!249 = !DILocation(line: 120, column: 49, scope: !235)
!250 = !DILocation(line: 120, column: 51, scope: !235)
!251 = !DILocation(line: 120, column: 12, scope: !235)
!252 = !DILocation(line: 120, column: 59, scope: !235)
!253 = !DILocation(line: 120, column: 56, scope: !235)
!254 = !DILocation(line: 120, column: 5, scope: !235)
!255 = distinct !DISubprogram(name: "verification_assume", scope: !256, file: !256, line: 113, type: !257, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!256 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!257 = !DISubroutineType(types: !258)
!258 = !{null, !225}
!259 = !DILocalVariable(name: "cond", arg: 1, scope: !255, file: !256, line: 113, type: !225)
!260 = !DILocation(line: 113, column: 29, scope: !255)
!261 = !DILocation(line: 115, column: 23, scope: !255)
!262 = !DILocation(line: 115, column: 5, scope: !255)
!263 = !DILocation(line: 116, column: 1, scope: !255)
!264 = distinct !DISubprogram(name: "twalock_acquire", scope: !42, file: !42, line: 84, type: !265, scopeLine: 85, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!265 = !DISubroutineType(types: !266)
!266 = !{null, !238}
!267 = !DILocalVariable(name: "l", arg: 1, scope: !264, file: !42, line: 84, type: !238)
!268 = !DILocation(line: 84, column: 28, scope: !264)
!269 = !DILocalVariable(name: "tx", scope: !264, file: !42, line: 86, type: !11)
!270 = !DILocation(line: 86, column: 15, scope: !264)
!271 = !DILocation(line: 86, column: 43, scope: !264)
!272 = !DILocation(line: 86, column: 46, scope: !264)
!273 = !DILocation(line: 86, column: 20, scope: !264)
!274 = !DILocalVariable(name: "dx", scope: !264, file: !42, line: 87, type: !11)
!275 = !DILocation(line: 87, column: 15, scope: !264)
!276 = !DILocation(line: 87, column: 20, scope: !264)
!277 = !DILocation(line: 88, column: 9, scope: !278)
!278 = distinct !DILexicalBlock(scope: !264, file: !42, line: 88, column: 9)
!279 = !DILocation(line: 88, column: 12, scope: !278)
!280 = !DILocation(line: 88, column: 9, scope: !264)
!281 = !DILocation(line: 89, column: 9, scope: !282)
!282 = distinct !DILexicalBlock(scope: !278, file: !42, line: 88, column: 18)
!283 = !DILocation(line: 92, column: 9, scope: !284)
!284 = distinct !DILexicalBlock(scope: !264, file: !42, line: 92, column: 9)
!285 = !DILocation(line: 92, column: 12, scope: !284)
!286 = !DILocation(line: 92, column: 9, scope: !264)
!287 = !DILocation(line: 93, column: 35, scope: !288)
!288 = distinct !DILexicalBlock(scope: !284, file: !42, line: 92, column: 21)
!289 = !DILocation(line: 93, column: 38, scope: !288)
!290 = !DILocation(line: 93, column: 9, scope: !288)
!291 = !DILocation(line: 94, column: 5, scope: !288)
!292 = !DILocation(line: 95, column: 29, scope: !264)
!293 = !DILocation(line: 95, column: 32, scope: !264)
!294 = !DILocation(line: 95, column: 39, scope: !264)
!295 = !DILocation(line: 95, column: 5, scope: !264)
!296 = !DILocation(line: 96, column: 1, scope: !264)
!297 = distinct !DISubprogram(name: "release", scope: !40, file: !40, line: 28, type: !215, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!298 = !DILocalVariable(name: "tid", arg: 1, scope: !297, file: !40, line: 28, type: !11)
!299 = !DILocation(line: 28, column: 19, scope: !297)
!300 = !DILocation(line: 30, column: 5, scope: !297)
!301 = !DILocation(line: 30, column: 5, scope: !302)
!302 = distinct !DILexicalBlock(scope: !297, file: !40, line: 30, column: 5)
!303 = !DILocation(line: 30, column: 5, scope: !304)
!304 = distinct !DILexicalBlock(scope: !302, file: !40, line: 30, column: 5)
!305 = !DILocation(line: 30, column: 5, scope: !306)
!306 = distinct !DILexicalBlock(scope: !304, file: !40, line: 30, column: 5)
!307 = !DILocation(line: 31, column: 5, scope: !297)
!308 = !DILocation(line: 32, column: 1, scope: !297)
!309 = distinct !DISubprogram(name: "twalock_release", scope: !42, file: !42, line: 103, type: !265, scopeLine: 104, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!310 = !DILocalVariable(name: "l", arg: 1, scope: !309, file: !42, line: 103, type: !238)
!311 = !DILocation(line: 103, column: 28, scope: !309)
!312 = !DILocalVariable(name: "k", scope: !309, file: !42, line: 105, type: !11)
!313 = !DILocation(line: 105, column: 15, scope: !309)
!314 = !DILocation(line: 105, column: 39, scope: !309)
!315 = !DILocation(line: 105, column: 42, scope: !309)
!316 = !DILocation(line: 105, column: 19, scope: !309)
!317 = !DILocation(line: 105, column: 49, scope: !309)
!318 = !DILocation(line: 106, column: 26, scope: !309)
!319 = !DILocation(line: 106, column: 29, scope: !309)
!320 = !DILocation(line: 106, column: 36, scope: !309)
!321 = !DILocation(line: 106, column: 5, scope: !309)
!322 = !DILocation(line: 107, column: 23, scope: !309)
!323 = !DILocation(line: 107, column: 5, scope: !309)
!324 = !DILocation(line: 108, column: 1, scope: !309)
!325 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !326, file: !326, line: 179, type: !327, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!326 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!327 = !DISubroutineType(types: !328)
!328 = !{!11, !329}
!329 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !330, size: 32)
!330 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !46)
!331 = !DILocalVariable(name: "a", arg: 1, scope: !325, file: !326, line: 179, type: !329)
!332 = !DILocation(line: 179, column: 39, scope: !325)
!333 = !DILocation(line: 181, column: 5, scope: !325)
!334 = !{i64 2147947201}
!335 = !DILocalVariable(name: "tmp", scope: !325, file: !326, line: 182, type: !11)
!336 = !DILocation(line: 182, column: 15, scope: !325)
!337 = !DILocation(line: 182, column: 49, scope: !325)
!338 = !DILocation(line: 182, column: 52, scope: !325)
!339 = !DILocation(line: 182, column: 32, scope: !325)
!340 = !DILocation(line: 183, column: 5, scope: !325)
!341 = !{i64 2147947241}
!342 = !DILocation(line: 184, column: 12, scope: !325)
!343 = !DILocation(line: 184, column: 5, scope: !325)
!344 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !326, file: !326, line: 1115, type: !345, scopeLine: 1116, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!345 = !DISubroutineType(types: !346)
!346 = !{!11, !347, !11, !11}
!347 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !46, size: 32)
!348 = !DILocalVariable(name: "a", arg: 1, scope: !344, file: !326, line: 1115, type: !347)
!349 = !DILocation(line: 1115, column: 36, scope: !344)
!350 = !DILocalVariable(name: "e", arg: 2, scope: !344, file: !326, line: 1115, type: !11)
!351 = !DILocation(line: 1115, column: 49, scope: !344)
!352 = !DILocalVariable(name: "v", arg: 3, scope: !344, file: !326, line: 1115, type: !11)
!353 = !DILocation(line: 1115, column: 62, scope: !344)
!354 = !DILocalVariable(name: "exp", scope: !344, file: !326, line: 1117, type: !11)
!355 = !DILocation(line: 1117, column: 15, scope: !344)
!356 = !DILocation(line: 1117, column: 32, scope: !344)
!357 = !DILocation(line: 1118, column: 5, scope: !344)
!358 = !{i64 2147952215}
!359 = !DILocation(line: 1119, column: 34, scope: !344)
!360 = !DILocation(line: 1119, column: 37, scope: !344)
!361 = !DILocation(line: 1119, column: 58, scope: !344)
!362 = !DILocation(line: 1119, column: 5, scope: !344)
!363 = !DILocation(line: 1121, column: 5, scope: !344)
!364 = !{i64 2147952257}
!365 = !DILocation(line: 1122, column: 12, scope: !344)
!366 = !DILocation(line: 1122, column: 5, scope: !344)
!367 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !368, file: !368, line: 2517, type: !369, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!368 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!369 = !DISubroutineType(types: !370)
!370 = !{!11, !347}
!371 = !DILocalVariable(name: "a", arg: 1, scope: !367, file: !368, line: 2517, type: !347)
!372 = !DILocation(line: 2517, column: 36, scope: !367)
!373 = !DILocation(line: 2519, column: 34, scope: !367)
!374 = !DILocation(line: 2519, column: 12, scope: !367)
!375 = !DILocation(line: 2519, column: 5, scope: !367)
!376 = distinct !DISubprogram(name: "_twalock_acquire_slowpath", scope: !42, file: !42, line: 129, type: !377, scopeLine: 130, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!377 = !DISubroutineType(types: !378)
!378 = !{null, !238, !11}
!379 = !DILocalVariable(name: "l", arg: 1, scope: !376, file: !42, line: 129, type: !238)
!380 = !DILocation(line: 129, column: 38, scope: !376)
!381 = !DILocalVariable(name: "t", arg: 2, scope: !376, file: !42, line: 129, type: !11)
!382 = !DILocation(line: 129, column: 51, scope: !376)
!383 = !DILocalVariable(name: "at", scope: !376, file: !42, line: 131, type: !11)
!384 = !DILocation(line: 131, column: 15, scope: !376)
!385 = !DILocation(line: 131, column: 20, scope: !376)
!386 = !DILocalVariable(name: "u", scope: !376, file: !42, line: 132, type: !11)
!387 = !DILocation(line: 132, column: 15, scope: !376)
!388 = !DILocation(line: 132, column: 39, scope: !376)
!389 = !DILocation(line: 132, column: 20, scope: !376)
!390 = !DILocalVariable(name: "k", scope: !376, file: !42, line: 133, type: !11)
!391 = !DILocation(line: 133, column: 15, scope: !376)
!392 = !DILocation(line: 133, column: 40, scope: !376)
!393 = !DILocation(line: 133, column: 43, scope: !376)
!394 = !DILocation(line: 133, column: 20, scope: !376)
!395 = !DILocalVariable(name: "dx", scope: !376, file: !42, line: 134, type: !11)
!396 = !DILocation(line: 134, column: 15, scope: !376)
!397 = !DILocation(line: 134, column: 20, scope: !376)
!398 = !DILocation(line: 136, column: 5, scope: !376)
!399 = !DILocation(line: 136, column: 12, scope: !376)
!400 = !DILocation(line: 136, column: 15, scope: !376)
!401 = !DILocation(line: 137, column: 38, scope: !402)
!402 = distinct !DILexicalBlock(scope: !376, file: !42, line: 136, column: 24)
!403 = !DILocation(line: 137, column: 53, scope: !402)
!404 = !DILocation(line: 137, column: 14, scope: !402)
!405 = !DILocation(line: 137, column: 12, scope: !402)
!406 = !DILocation(line: 138, column: 14, scope: !402)
!407 = !DILocation(line: 138, column: 12, scope: !402)
!408 = distinct !{!408, !398, !409, !126}
!409 = !DILocation(line: 139, column: 5, scope: !376)
!410 = !DILocation(line: 140, column: 1, scope: !376)
!411 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !368, file: !368, line: 4390, type: !412, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!412 = !DISubroutineType(types: !413)
!413 = !{!11, !329, !11}
!414 = !DILocalVariable(name: "a", arg: 1, scope: !411, file: !368, line: 4390, type: !329)
!415 = !DILocation(line: 4390, column: 43, scope: !411)
!416 = !DILocalVariable(name: "c", arg: 2, scope: !411, file: !368, line: 4390, type: !11)
!417 = !DILocation(line: 4390, column: 56, scope: !411)
!418 = !DILocalVariable(name: "ret", scope: !411, file: !368, line: 4392, type: !11)
!419 = !DILocation(line: 4392, column: 15, scope: !411)
!420 = !DILocation(line: 4392, column: 21, scope: !411)
!421 = !DILocalVariable(name: "o", scope: !411, file: !368, line: 4393, type: !11)
!422 = !DILocation(line: 4393, column: 15, scope: !411)
!423 = !DILocalVariable(name: "tmp", scope: !424, file: !368, line: 4394, type: !96)
!424 = distinct !DILexicalBlock(scope: !411, file: !368, line: 4394, column: 5)
!425 = !DILocation(line: 4394, column: 5, scope: !424)
!426 = !DILocation(line: 4394, column: 5, scope: !427)
!427 = distinct !DILexicalBlock(scope: !424, file: !368, line: 4394, column: 5)
!428 = !DILocation(line: 4395, column: 9, scope: !429)
!429 = distinct !DILexicalBlock(scope: !427, file: !368, line: 4394, column: 52)
!430 = !DILocation(line: 4395, column: 9, scope: !431)
!431 = distinct !DILexicalBlock(scope: !429, file: !368, line: 4395, column: 9)
!432 = !DILocation(line: 4396, column: 15, scope: !429)
!433 = !DILocation(line: 4396, column: 13, scope: !429)
!434 = distinct !{!434, !425, !435, !126}
!435 = !DILocation(line: 4397, column: 5, scope: !424)
!436 = !DILocation(line: 4398, column: 12, scope: !411)
!437 = !DILocation(line: 4398, column: 5, scope: !411)
!438 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !326, file: !326, line: 2393, type: !439, scopeLine: 2394, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!439 = !DISubroutineType(types: !440)
!440 = !{!11, !347, !11}
!441 = !DILocalVariable(name: "a", arg: 1, scope: !438, file: !326, line: 2393, type: !347)
!442 = !DILocation(line: 2393, column: 36, scope: !438)
!443 = !DILocalVariable(name: "v", arg: 2, scope: !438, file: !326, line: 2393, type: !11)
!444 = !DILocation(line: 2393, column: 49, scope: !438)
!445 = !DILocation(line: 2395, column: 5, scope: !438)
!446 = !{i64 2147958793}
!447 = !DILocalVariable(name: "tmp", scope: !438, file: !326, line: 2396, type: !11)
!448 = !DILocation(line: 2396, column: 15, scope: !438)
!449 = !DILocation(line: 2396, column: 52, scope: !438)
!450 = !DILocation(line: 2396, column: 55, scope: !438)
!451 = !DILocation(line: 2396, column: 59, scope: !438)
!452 = !DILocation(line: 2396, column: 32, scope: !438)
!453 = !DILocation(line: 2397, column: 5, scope: !438)
!454 = !{i64 2147958833}
!455 = !DILocation(line: 2398, column: 12, scope: !438)
!456 = !DILocation(line: 2398, column: 5, scope: !438)
!457 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !326, file: !326, line: 193, type: !327, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!458 = !DILocalVariable(name: "a", arg: 1, scope: !457, file: !326, line: 193, type: !329)
!459 = !DILocation(line: 193, column: 39, scope: !457)
!460 = !DILocation(line: 195, column: 5, scope: !457)
!461 = !{i64 2147947279}
!462 = !DILocalVariable(name: "tmp", scope: !457, file: !326, line: 196, type: !11)
!463 = !DILocation(line: 196, column: 15, scope: !457)
!464 = !DILocation(line: 196, column: 49, scope: !457)
!465 = !DILocation(line: 196, column: 52, scope: !457)
!466 = !DILocation(line: 196, column: 32, scope: !457)
!467 = !DILocation(line: 197, column: 5, scope: !457)
!468 = !{i64 2147947319}
!469 = !DILocation(line: 198, column: 12, scope: !457)
!470 = !DILocation(line: 198, column: 5, scope: !457)
!471 = distinct !DISubprogram(name: "vatomic32_await_neq_acq", scope: !368, file: !368, line: 4253, type: !412, scopeLine: 4254, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!472 = !DILocalVariable(name: "a", arg: 1, scope: !471, file: !368, line: 4253, type: !329)
!473 = !DILocation(line: 4253, column: 44, scope: !471)
!474 = !DILocalVariable(name: "c", arg: 2, scope: !471, file: !368, line: 4253, type: !11)
!475 = !DILocation(line: 4253, column: 57, scope: !471)
!476 = !DILocalVariable(name: "cur", scope: !471, file: !368, line: 4255, type: !11)
!477 = !DILocation(line: 4255, column: 15, scope: !471)
!478 = !DILocalVariable(name: "tmp", scope: !479, file: !368, line: 4256, type: !96)
!479 = distinct !DILexicalBlock(scope: !471, file: !368, line: 4256, column: 5)
!480 = !DILocation(line: 4256, column: 5, scope: !479)
!481 = !DILocation(line: 4256, column: 5, scope: !482)
!482 = distinct !DILexicalBlock(scope: !479, file: !368, line: 4256, column: 5)
!483 = !DILocation(line: 4257, column: 9, scope: !484)
!484 = distinct !DILexicalBlock(scope: !482, file: !368, line: 4256, column: 59)
!485 = !DILocation(line: 4257, column: 9, scope: !486)
!486 = distinct !DILexicalBlock(scope: !484, file: !368, line: 4257, column: 9)
!487 = distinct !{!487, !480, !488, !126}
!488 = !DILocation(line: 4258, column: 5, scope: !479)
!489 = !DILocation(line: 4259, column: 12, scope: !471)
!490 = !DILocation(line: 4259, column: 5, scope: !471)
!491 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !326, file: !326, line: 428, type: !492, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!492 = !DISubroutineType(types: !493)
!493 = !{null, !347, !11}
!494 = !DILocalVariable(name: "a", arg: 1, scope: !491, file: !326, line: 428, type: !347)
!495 = !DILocation(line: 428, column: 34, scope: !491)
!496 = !DILocalVariable(name: "v", arg: 2, scope: !491, file: !326, line: 428, type: !11)
!497 = !DILocation(line: 428, column: 47, scope: !491)
!498 = !DILocation(line: 430, column: 5, scope: !491)
!499 = !{i64 2147948605}
!500 = !DILocation(line: 431, column: 23, scope: !491)
!501 = !DILocation(line: 431, column: 26, scope: !491)
!502 = !DILocation(line: 431, column: 30, scope: !491)
!503 = !DILocation(line: 431, column: 5, scope: !491)
!504 = !DILocation(line: 432, column: 5, scope: !491)
!505 = !{i64 2147948645}
!506 = !DILocation(line: 433, column: 1, scope: !491)
!507 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !368, file: !368, line: 2946, type: !508, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!508 = !DISubroutineType(types: !509)
!509 = !{null, !347}
!510 = !DILocalVariable(name: "a", arg: 1, scope: !507, file: !368, line: 2946, type: !347)
!511 = !DILocation(line: 2946, column: 32, scope: !507)
!512 = !DILocation(line: 2948, column: 33, scope: !507)
!513 = !DILocation(line: 2948, column: 11, scope: !507)
!514 = !DILocation(line: 2949, column: 1, scope: !507)
!515 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !368, file: !368, line: 2506, type: !369, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!516 = !DILocalVariable(name: "a", arg: 1, scope: !515, file: !368, line: 2506, type: !347)
!517 = !DILocation(line: 2506, column: 36, scope: !515)
!518 = !DILocation(line: 2508, column: 34, scope: !515)
!519 = !DILocation(line: 2508, column: 12, scope: !515)
!520 = !DILocation(line: 2508, column: 5, scope: !515)
!521 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !326, file: !326, line: 2379, type: !439, scopeLine: 2380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!522 = !DILocalVariable(name: "a", arg: 1, scope: !521, file: !326, line: 2379, type: !347)
!523 = !DILocation(line: 2379, column: 36, scope: !521)
!524 = !DILocalVariable(name: "v", arg: 2, scope: !521, file: !326, line: 2379, type: !11)
!525 = !DILocation(line: 2379, column: 49, scope: !521)
!526 = !DILocation(line: 2381, column: 5, scope: !521)
!527 = !{i64 2147958715}
!528 = !DILocalVariable(name: "tmp", scope: !521, file: !326, line: 2382, type: !11)
!529 = !DILocation(line: 2382, column: 15, scope: !521)
!530 = !DILocation(line: 2382, column: 52, scope: !521)
!531 = !DILocation(line: 2382, column: 55, scope: !521)
!532 = !DILocation(line: 2382, column: 59, scope: !521)
!533 = !DILocation(line: 2382, column: 32, scope: !521)
!534 = !DILocation(line: 2383, column: 5, scope: !521)
!535 = !{i64 2147958755}
!536 = !DILocation(line: 2384, column: 12, scope: !521)
!537 = !DILocation(line: 2384, column: 5, scope: !521)
