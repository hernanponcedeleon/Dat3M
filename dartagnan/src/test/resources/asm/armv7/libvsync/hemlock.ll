; ModuleID = '/opt/libvsync/test/spinlock/hemlock.c'
source_filename = "/opt/libvsync/test/spinlock/hemlock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.hemlock_s = type { %struct.vatomicptr_s }
%struct.vatomicptr_s = type { ptr }
%struct.hem_node_s = type { %struct.vatomicptr_s }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !56
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !23
@.str.1 = private unnamed_addr constant [46 x i8] c"/opt/libvsync/include/test/boilerplate/lock.h\00", align 1, !dbg !30
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !35
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 1 + 0)\00", align 1, !dbg !39
@lock = dso_local global %struct.hemlock_s zeroinitializer, align 4, !dbg !44
@nodes = dso_local global [3 x %struct.hem_node_s] zeroinitializer, align 4, !dbg !51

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
  %8 = icmp eq i32 %7, 4, !dbg !88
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
    #dbg_declare(ptr %2, !98, !DIExpression(), !103)
  call void @init(), !dbg !104
  call void @verification_loop_bound(i32 noundef 4), !dbg !105
    #dbg_declare(ptr %3, !106, !DIExpression(), !108)
  store i32 0, ptr %3, align 4, !dbg !108
  br label %5, !dbg !109

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !110
  %7 = icmp ult i32 %6, 3, !dbg !112
  br i1 %7, label %8, label %17, !dbg !113

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !114
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !116
  %11 = load i32, ptr %3, align 4, !dbg !117
  %12 = inttoptr i32 %11 to ptr, !dbg !118
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !119
  br label %14, !dbg !120

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !121
  %16 = add i32 %15, 1, !dbg !121
  store i32 %16, ptr %3, align 4, !dbg !121
  br label %5, !dbg !122, !llvm.loop !123

17:                                               ; preds = %5
  call void @post(), !dbg !126
  call void @verification_loop_bound(i32 noundef 4), !dbg !127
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

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_bound(i32 noundef %0) #0 !dbg !148 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !152, !DIExpression(), !153)
  %3 = load i32, ptr %2, align 4, !dbg !154
  call void @__VERIFIER_loop_bound(i32 noundef %3), !dbg !155
  ret void, !dbg !156
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !157 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !160, !DIExpression(), !161)
    #dbg_declare(ptr %3, !162, !DIExpression(), !163)
  %7 = load ptr, ptr %2, align 4, !dbg !164
  %8 = ptrtoint ptr %7 to i32, !dbg !165
  store i32 %8, ptr %3, align 4, !dbg !163
  call void @verification_loop_bound(i32 noundef 3), !dbg !166
    #dbg_declare(ptr %4, !167, !DIExpression(), !169)
  store i32 0, ptr %4, align 4, !dbg !169
  br label %9, !dbg !170

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !171
  %11 = icmp eq i32 %10, 0, !dbg !173
  br i1 %11, label %21, label %12, !dbg !174

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !175
  %14 = icmp eq i32 %13, 1, !dbg !175
  br i1 %14, label %15, label %19, !dbg !175

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !175
  %17 = add i32 %16, 1, !dbg !175
  %18 = icmp ult i32 %17, 2, !dbg !175
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !176
  br label %21, !dbg !174

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !177

23:                                               ; preds = %21
  call void @verification_loop_bound(i32 noundef 2), !dbg !178
    #dbg_declare(ptr %5, !180, !DIExpression(), !182)
  store i32 0, ptr %5, align 4, !dbg !182
  br label %24, !dbg !183

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !184
  %26 = icmp eq i32 %25, 0, !dbg !186
  br i1 %26, label %36, label %27, !dbg !187

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !188
  %29 = icmp eq i32 %28, 1, !dbg !188
  br i1 %29, label %30, label %34, !dbg !188

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !188
  %32 = add i32 %31, 1, !dbg !188
  %33 = icmp ult i32 %32, 1, !dbg !188
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !189
  br label %36, !dbg !187

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !190

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !191
  call void @acquire(i32 noundef %39), !dbg !193
  call void @cs(), !dbg !194
  br label %40, !dbg !195

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !196
  %42 = add nsw i32 %41, 1, !dbg !196
  store i32 %42, ptr %5, align 4, !dbg !196
  br label %24, !dbg !197, !llvm.loop !198

43:                                               ; preds = %36
  call void @verification_loop_bound(i32 noundef 2), !dbg !200
    #dbg_declare(ptr %6, !201, !DIExpression(), !203)
  store i32 0, ptr %6, align 4, !dbg !203
  br label %44, !dbg !204

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !205
  %46 = icmp eq i32 %45, 0, !dbg !207
  br i1 %46, label %56, label %47, !dbg !208

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !209
  %49 = icmp eq i32 %48, 1, !dbg !209
  br i1 %49, label %50, label %54, !dbg !209

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !209
  %52 = add i32 %51, 1, !dbg !209
  %53 = icmp ult i32 %52, 1, !dbg !209
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !210
  br label %56, !dbg !208

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !211

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !212
  call void @release(i32 noundef %59), !dbg !214
  br label %60, !dbg !215

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !216
  %62 = add nsw i32 %61, 1, !dbg !216
  store i32 %62, ptr %6, align 4, !dbg !216
  br label %44, !dbg !217, !llvm.loop !218

63:                                               ; preds = %56
  br label %64, !dbg !220

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !221
  %66 = add nsw i32 %65, 1, !dbg !221
  store i32 %66, ptr %4, align 4, !dbg !221
  br label %9, !dbg !222, !llvm.loop !223

67:                                               ; preds = %21
  ret ptr null, !dbg !225
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !226 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !227, !DIExpression(), !228)
  %4 = load i32, ptr %2, align 4, !dbg !229
  %5 = icmp eq i32 %4, 2, !dbg !231
  br i1 %5, label %6, label %14, !dbg !232

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !233, !DIExpression(), !237)
  %7 = load i32, ptr %2, align 4, !dbg !238
  %8 = getelementptr inbounds [3 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %7, !dbg !239
  %9 = call i32 @hemlock_tryacquire(ptr noundef @lock, ptr noundef %8), !dbg !240
  %10 = icmp ne i32 %9, 0, !dbg !240
  %11 = zext i1 %10 to i8, !dbg !237
  store i8 %11, ptr %3, align 1, !dbg !237
  %12 = load i8, ptr %3, align 1, !dbg !241
  %13 = trunc i8 %12 to i1, !dbg !241
  call void @verification_assume(i1 noundef zeroext %13), !dbg !242
  br label %17, !dbg !243

14:                                               ; preds = %1
  %15 = load i32, ptr %2, align 4, !dbg !244
  %16 = getelementptr inbounds [3 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %15, !dbg !246
  call void @hemlock_acquire(ptr noundef @lock, ptr noundef %16), !dbg !247
  br label %17

17:                                               ; preds = %14, %6
  ret void, !dbg !248
}

; Function Attrs: noinline nounwind optnone
define internal i32 @hemlock_tryacquire(ptr noundef %0, ptr noundef %1) #0 !dbg !249 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !253, !DIExpression(), !254)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !255, !DIExpression(), !256)
    #dbg_declare(ptr %5, !257, !DIExpression(), !258)
  store ptr null, ptr %5, align 4, !dbg !258
  %6 = load ptr, ptr %4, align 4, !dbg !259
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0, !dbg !260
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !261
  %8 = load ptr, ptr %3, align 4, !dbg !262
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0, !dbg !263
  %10 = load ptr, ptr %4, align 4, !dbg !264
  %11 = call ptr @vatomicptr_cmpxchg_acq(ptr noundef %9, ptr noundef null, ptr noundef %10), !dbg !265
  store ptr %11, ptr %5, align 4, !dbg !266
  %12 = load ptr, ptr %5, align 4, !dbg !267
  %13 = icmp eq ptr %12, null, !dbg !268
  %14 = zext i1 %13 to i32, !dbg !268
  ret i32 %14, !dbg !269
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_assume(i1 noundef zeroext %0) #0 !dbg !270 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !273, !DIExpression(), !274)
  %4 = load i8, ptr %2, align 1, !dbg !275
  %5 = trunc i8 %4 to i1, !dbg !275
  %6 = zext i1 %5 to i32, !dbg !275
  call void @__VERIFIER_assume(i32 noundef %6), !dbg !276
  ret void, !dbg !277
}

; Function Attrs: noinline nounwind optnone
define internal void @hemlock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !278 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !281, !DIExpression(), !282)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !283, !DIExpression(), !284)
    #dbg_declare(ptr %5, !285, !DIExpression(), !286)
  store ptr null, ptr %5, align 4, !dbg !286
  %6 = load ptr, ptr %4, align 4, !dbg !287
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0, !dbg !288
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !289
  %8 = load ptr, ptr %3, align 4, !dbg !290
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0, !dbg !291
  %10 = load ptr, ptr %4, align 4, !dbg !292
  %11 = call ptr @vatomicptr_xchg(ptr noundef %9, ptr noundef %10), !dbg !293
  store ptr %11, ptr %5, align 4, !dbg !294
  %12 = load ptr, ptr %5, align 4, !dbg !295
  %13 = icmp eq ptr %12, null, !dbg !297
  br i1 %13, label %14, label %15, !dbg !298

14:                                               ; preds = %2
  br label %22, !dbg !299

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 4, !dbg !301
  %17 = getelementptr inbounds %struct.hem_node_s, ptr %16, i32 0, i32 0, !dbg !302
  %18 = load ptr, ptr %3, align 4, !dbg !303
  %19 = call ptr @vatomicptr_await_eq_acq(ptr noundef %17, ptr noundef %18), !dbg !304
  %20 = load ptr, ptr %5, align 4, !dbg !305
  %21 = getelementptr inbounds %struct.hem_node_s, ptr %20, i32 0, i32 0, !dbg !306
  call void @vatomicptr_write_rlx(ptr noundef %21, ptr noundef null), !dbg !307
  br label %22, !dbg !308

22:                                               ; preds = %15, %14
  ret void, !dbg !308
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !309 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !310, !DIExpression(), !311)
  %3 = load i32, ptr %2, align 4, !dbg !312
  %4 = getelementptr inbounds [3 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %3, !dbg !313
  call void @hemlock_release(ptr noundef @lock, ptr noundef %4), !dbg !314
  ret void, !dbg !315
}

; Function Attrs: noinline nounwind optnone
define internal void @hemlock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !316 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !317, !DIExpression(), !318)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !319, !DIExpression(), !320)
  %5 = load ptr, ptr %3, align 4, !dbg !321
  %6 = getelementptr inbounds %struct.hemlock_s, ptr %5, i32 0, i32 0, !dbg !323
  %7 = call ptr @vatomicptr_read_rlx(ptr noundef %6), !dbg !324
  %8 = load ptr, ptr %4, align 4, !dbg !325
  %9 = icmp eq ptr %7, %8, !dbg !326
  br i1 %9, label %10, label %18, !dbg !327

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 4, !dbg !328
  %12 = getelementptr inbounds %struct.hemlock_s, ptr %11, i32 0, i32 0, !dbg !329
  %13 = load ptr, ptr %4, align 4, !dbg !330
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !331
  %15 = load ptr, ptr %4, align 4, !dbg !332
  %16 = icmp eq ptr %14, %15, !dbg !333
  br i1 %16, label %17, label %18, !dbg !334

17:                                               ; preds = %10
  br label %25, !dbg !335

18:                                               ; preds = %10, %2
  %19 = load ptr, ptr %4, align 4, !dbg !337
  %20 = getelementptr inbounds %struct.hem_node_s, ptr %19, i32 0, i32 0, !dbg !338
  %21 = load ptr, ptr %3, align 4, !dbg !339
  call void @vatomicptr_write_rel(ptr noundef %20, ptr noundef %21), !dbg !340
  %22 = load ptr, ptr %4, align 4, !dbg !341
  %23 = getelementptr inbounds %struct.hem_node_s, ptr %22, i32 0, i32 0, !dbg !342
  %24 = call ptr @vatomicptr_await_eq_rlx(ptr noundef %23, ptr noundef null), !dbg !343
  br label %25, !dbg !344

25:                                               ; preds = %18, %17
  ret void, !dbg !344
}

declare void @__VERIFIER_loop_bound(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !345 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !350, !DIExpression(), !351)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !352, !DIExpression(), !353)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !354, !srcloc !355
  %6 = load ptr, ptr %3, align 4, !dbg !356
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !357
  %8 = load ptr, ptr %4, align 4, !dbg !358
  store ptr %8, ptr %5, align 4, !dbg !359
  %9 = load i32, ptr %5, align 4, !dbg !359
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !359
  call void asm sideeffect "", "~{memory}"() #5, !dbg !360, !srcloc !361
  ret void, !dbg !362
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_acq(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !363 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !366, !DIExpression(), !367)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !368, !DIExpression(), !369)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !370, !DIExpression(), !371)
    #dbg_declare(ptr %7, !372, !DIExpression(), !373)
  %10 = load ptr, ptr %5, align 4, !dbg !374
  store ptr %10, ptr %7, align 4, !dbg !373
  call void asm sideeffect "", "~{memory}"() #5, !dbg !375, !srcloc !376
  %11 = load ptr, ptr %4, align 4, !dbg !377
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !378
  %13 = load ptr, ptr %6, align 4, !dbg !379
  store ptr %13, ptr %8, align 4, !dbg !380
  %14 = load i32, ptr %7, align 4, !dbg !380
  %15 = load i32, ptr %8, align 4, !dbg !380
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !380
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !380
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !380
  br i1 %18, label %20, label %19, !dbg !380

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !380
  br label %20, !dbg !380

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !380
  store i8 %21, ptr %9, align 1, !dbg !380
  %22 = load i8, ptr %9, align 1, !dbg !380
  %23 = trunc i8 %22 to i1, !dbg !380
  call void asm sideeffect "", "~{memory}"() #5, !dbg !381, !srcloc !382
  %24 = load ptr, ptr %7, align 4, !dbg !383
  ret ptr %24, !dbg !384
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !385 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !388, !DIExpression(), !389)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !390, !DIExpression(), !391)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !392, !srcloc !393
    #dbg_declare(ptr %5, !394, !DIExpression(), !395)
  %8 = load ptr, ptr %3, align 4, !dbg !396
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !397
  %10 = load ptr, ptr %4, align 4, !dbg !398
  store ptr %10, ptr %6, align 4, !dbg !399
  %11 = load i32, ptr %6, align 4, !dbg !399
  %12 = atomicrmw xchg ptr %9, i32 %11 seq_cst, align 4, !dbg !399
  store i32 %12, ptr %7, align 4, !dbg !399
  %13 = load ptr, ptr %7, align 4, !dbg !399
  store ptr %13, ptr %5, align 4, !dbg !395
  call void asm sideeffect "", "~{memory}"() #5, !dbg !400, !srcloc !401
  %14 = load ptr, ptr %5, align 4, !dbg !402
  ret ptr %14, !dbg !403
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_eq_acq(ptr noundef %0, ptr noundef %1) #0 !dbg !404 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !406, !DIExpression(), !407)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !408, !DIExpression(), !409)
    #dbg_declare(ptr %5, !410, !DIExpression(), !411)
  %7 = load ptr, ptr %4, align 4, !dbg !412
  store ptr %7, ptr %5, align 4, !dbg !411
    #dbg_declare(ptr %6, !413, !DIExpression(), !414)
  store ptr null, ptr %6, align 4, !dbg !414
  call void @verification_loop_begin(), !dbg !415
  br label %8, !dbg !415

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !417
  %9 = load ptr, ptr %3, align 4, !dbg !417
  %10 = call ptr @vatomicptr_read_acq(ptr noundef %9), !dbg !417
  store ptr %10, ptr %6, align 4, !dbg !417
  %11 = load ptr, ptr %4, align 4, !dbg !417
  %12 = icmp ne ptr %10, %11, !dbg !417
  br i1 %12, label %13, label %14, !dbg !417

13:                                               ; preds = %8
  br label %15, !dbg !417

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !417
  br label %15, !dbg !417

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !417
  %17 = icmp ne i32 %16, 0, !dbg !415
  br i1 %17, label %18, label %23, !dbg !415

18:                                               ; preds = %15
  br label %19, !dbg !419

19:                                               ; preds = %18
  br label %20, !dbg !421

20:                                               ; preds = %19
  %21 = load ptr, ptr %6, align 4, !dbg !423
  store ptr %21, ptr %5, align 4, !dbg !424
  br label %22, !dbg !425

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !417
  br label %8, !dbg !417, !llvm.loop !426

23:                                               ; preds = %15
  %24 = load ptr, ptr %5, align 4, !dbg !428
  ret ptr %24, !dbg !429
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !430 {
  ret void, !dbg !431
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !432 {
  ret void, !dbg !433
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !434 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !437, !DIExpression(), !438)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !439, !srcloc !440
    #dbg_declare(ptr %3, !441, !DIExpression(), !442)
  %5 = load ptr, ptr %2, align 4, !dbg !443
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !444
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !445
  store i32 %7, ptr %4, align 4, !dbg !445
  %8 = load ptr, ptr %4, align 4, !dbg !445
  store ptr %8, ptr %3, align 4, !dbg !442
  call void asm sideeffect "", "~{memory}"() #5, !dbg !446, !srcloc !447
  %9 = load ptr, ptr %3, align 4, !dbg !448
  ret ptr %9, !dbg !449
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !450 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !453, !DIExpression(), !454)
  ret void, !dbg !455
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !456 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !457, !DIExpression(), !458)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !459, !srcloc !460
    #dbg_declare(ptr %3, !461, !DIExpression(), !462)
  %5 = load ptr, ptr %2, align 4, !dbg !463
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !464
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !465
  store i32 %7, ptr %4, align 4, !dbg !465
  %8 = load ptr, ptr %4, align 4, !dbg !465
  store ptr %8, ptr %3, align 4, !dbg !462
  call void asm sideeffect "", "~{memory}"() #5, !dbg !466, !srcloc !467
  %9 = load ptr, ptr %3, align 4, !dbg !468
  ret ptr %9, !dbg !469
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !470 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !471, !DIExpression(), !472)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !473, !DIExpression(), !474)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !475, !DIExpression(), !476)
    #dbg_declare(ptr %7, !477, !DIExpression(), !478)
  %10 = load ptr, ptr %5, align 4, !dbg !479
  store ptr %10, ptr %7, align 4, !dbg !478
  call void asm sideeffect "", "~{memory}"() #5, !dbg !480, !srcloc !481
  %11 = load ptr, ptr %4, align 4, !dbg !482
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !483
  %13 = load ptr, ptr %6, align 4, !dbg !484
  store ptr %13, ptr %8, align 4, !dbg !485
  %14 = load i32, ptr %7, align 4, !dbg !485
  %15 = load i32, ptr %8, align 4, !dbg !485
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !485
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !485
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !485
  br i1 %18, label %20, label %19, !dbg !485

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !485
  br label %20, !dbg !485

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !485
  store i8 %21, ptr %9, align 1, !dbg !485
  %22 = load i8, ptr %9, align 1, !dbg !485
  %23 = trunc i8 %22 to i1, !dbg !485
  call void asm sideeffect "", "~{memory}"() #5, !dbg !486, !srcloc !487
  %24 = load ptr, ptr %7, align 4, !dbg !488
  ret ptr %24, !dbg !489
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !490 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !491, !DIExpression(), !492)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !493, !DIExpression(), !494)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !495, !srcloc !496
  %6 = load ptr, ptr %3, align 4, !dbg !497
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !498
  %8 = load ptr, ptr %4, align 4, !dbg !499
  store ptr %8, ptr %5, align 4, !dbg !500
  %9 = load i32, ptr %5, align 4, !dbg !500
  store atomic i32 %9, ptr %7 release, align 4, !dbg !500
  call void asm sideeffect "", "~{memory}"() #5, !dbg !501, !srcloc !502
  ret void, !dbg !503
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_eq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !504 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !505, !DIExpression(), !506)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !507, !DIExpression(), !508)
    #dbg_declare(ptr %5, !509, !DIExpression(), !510)
  %7 = load ptr, ptr %4, align 4, !dbg !511
  store ptr %7, ptr %5, align 4, !dbg !510
    #dbg_declare(ptr %6, !512, !DIExpression(), !513)
  store ptr null, ptr %6, align 4, !dbg !513
  call void @verification_loop_begin(), !dbg !514
  br label %8, !dbg !514

8:                                                ; preds = %22, %2
  call void @verification_spin_start(), !dbg !516
  %9 = load ptr, ptr %3, align 4, !dbg !516
  %10 = call ptr @vatomicptr_read_rlx(ptr noundef %9), !dbg !516
  store ptr %10, ptr %6, align 4, !dbg !516
  %11 = load ptr, ptr %4, align 4, !dbg !516
  %12 = icmp ne ptr %10, %11, !dbg !516
  br i1 %12, label %13, label %14, !dbg !516

13:                                               ; preds = %8
  br label %15, !dbg !516

14:                                               ; preds = %8
  call void @verification_spin_end(i32 noundef 1), !dbg !516
  br label %15, !dbg !516

15:                                               ; preds = %14, %13
  %16 = phi i32 [ 1, %13 ], [ 0, %14 ], !dbg !516
  %17 = icmp ne i32 %16, 0, !dbg !514
  br i1 %17, label %18, label %23, !dbg !514

18:                                               ; preds = %15
  br label %19, !dbg !518

19:                                               ; preds = %18
  br label %20, !dbg !520

20:                                               ; preds = %19
  %21 = load ptr, ptr %6, align 4, !dbg !522
  store ptr %21, ptr %5, align 4, !dbg !523
  br label %22, !dbg !524

22:                                               ; preds = %20
  call void @verification_spin_end(i32 noundef 0), !dbg !516
  br label %8, !dbg !516, !llvm.loop !525

23:                                               ; preds = %15
  %24 = load ptr, ptr %5, align 4, !dbg !527
  ret ptr %24, !dbg !528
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !25, line: 88, type: !58, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !22, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/hemlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "56146365e28e52d648be56e97d7fb690")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 37, baseType: !8)
!7 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "hem_node_t", file: !13, line: 27, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/hemlock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "356b911799ac43b020ee5905cae8d263")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hem_node_s", file: !13, line: 25, size: 32, elements: !15)
!15 = !{!16}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "grant", scope: !14, file: !13, line: 26, baseType: !17, size: 32, align: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 32)
!22 = !{!23, !30, !35, !39, !44, !51, !0, !56}
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(scope: null, file: !25, line: 100, type: !26, isLocal: true, isDefinition: true)
!25 = !DIFile(filename: "libvsync/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d689a6987f72148dad99548d545cde0a")
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 136, elements: !28)
!27 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!28 = !{!29}
!29 = !DISubrange(count: 17)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !25, line: 100, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 368, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 46)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !25, line: 100, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !28)
!38 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !27)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(scope: null, file: !25, line: 101, type: !41, isLocal: true, isDefinition: true)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 176, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 22)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !46, line: 17, type: !47, isLocal: false, isDefinition: true)
!46 = !DIFile(filename: "libvsync/test/spinlock/hemlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "56146365e28e52d648be56e97d7fb690")
!47 = !DIDerivedType(tag: DW_TAG_typedef, name: "hemlock_t", file: !13, line: 32, baseType: !48)
!48 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "hemlock_s", file: !13, line: 30, size: 32, elements: !49)
!49 = !{!50}
!50 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !48, file: !13, line: 31, baseType: !17, size: 32, align: 32)
!51 = !DIGlobalVariableExpression(var: !52, expr: !DIExpression())
!52 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !46, line: 18, type: !53, isLocal: false, isDefinition: true)
!53 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 96, elements: !54)
!54 = !{!55}
!55 = !DISubrange(count: 3)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !25, line: 89, type: !58, isLocal: true, isDefinition: true)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 35, baseType: !59)
!59 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !60, line: 26, baseType: !61)
!60 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!61 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !62, line: 42, baseType: !10)
!62 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!63 = !{i32 7, !"Dwarf Version", i32 5}
!64 = !{i32 2, !"Debug Info Version", i32 3}
!65 = !{i32 1, !"wchar_size", i32 4}
!66 = !{i32 1, !"min_enum_size", i32 4}
!67 = !{i32 8, !"PIC Level", i32 2}
!68 = !{i32 7, !"PIE Level", i32 2}
!69 = !{i32 7, !"frame-pointer", i32 2}
!70 = !{!"Debian clang version 19.1.7 (3+b1)"}
!71 = distinct !DISubprogram(name: "init", scope: !25, file: !25, line: 56, type: !72, scopeLine: 57, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!72 = !DISubroutineType(types: !73)
!73 = !{null}
!74 = !DILocation(line: 58, column: 1, scope: !71)
!75 = distinct !DISubprogram(name: "post", scope: !25, file: !25, line: 65, type: !72, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!76 = !DILocation(line: 67, column: 1, scope: !75)
!77 = distinct !DISubprogram(name: "fini", scope: !25, file: !25, line: 74, type: !72, scopeLine: 75, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DILocation(line: 76, column: 1, scope: !77)
!79 = distinct !DISubprogram(name: "cs", scope: !25, file: !25, line: 92, type: !72, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!80 = !DILocation(line: 94, column: 11, scope: !79)
!81 = !DILocation(line: 95, column: 11, scope: !79)
!82 = !DILocation(line: 96, column: 1, scope: !79)
!83 = distinct !DISubprogram(name: "check", scope: !25, file: !25, line: 98, type: !72, scopeLine: 99, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 100, column: 5, scope: !85)
!85 = distinct !DILexicalBlock(scope: !86, file: !25, line: 100, column: 5)
!86 = distinct !DILexicalBlock(scope: !83, file: !25, line: 100, column: 5)
!87 = !DILocation(line: 100, column: 5, scope: !86)
!88 = !DILocation(line: 101, column: 5, scope: !89)
!89 = distinct !DILexicalBlock(scope: !90, file: !25, line: 101, column: 5)
!90 = distinct !DILexicalBlock(scope: !83, file: !25, line: 101, column: 5)
!91 = !DILocation(line: 101, column: 5, scope: !90)
!92 = !DILocation(line: 102, column: 1, scope: !83)
!93 = distinct !DISubprogram(name: "main", scope: !25, file: !25, line: 137, type: !94, scopeLine: 138, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!94 = !DISubroutineType(types: !95)
!95 = !{!96}
!96 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!97 = !{}
!98 = !DILocalVariable(name: "t", scope: !93, file: !25, line: 139, type: !99)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !100, size: 96, elements: !54)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !101, line: 27, baseType: !102)
!101 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!102 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!103 = !DILocation(line: 139, column: 15, scope: !93)
!104 = !DILocation(line: 147, column: 5, scope: !93)
!105 = !DILocation(line: 149, column: 5, scope: !93)
!106 = !DILocalVariable(name: "i", scope: !107, file: !25, line: 150, type: !6)
!107 = distinct !DILexicalBlock(scope: !93, file: !25, line: 150, column: 5)
!108 = !DILocation(line: 150, column: 21, scope: !107)
!109 = !DILocation(line: 150, column: 10, scope: !107)
!110 = !DILocation(line: 150, column: 28, scope: !111)
!111 = distinct !DILexicalBlock(scope: !107, file: !25, line: 150, column: 5)
!112 = !DILocation(line: 150, column: 30, scope: !111)
!113 = !DILocation(line: 150, column: 5, scope: !107)
!114 = !DILocation(line: 151, column: 33, scope: !115)
!115 = distinct !DILexicalBlock(scope: !111, file: !25, line: 150, column: 47)
!116 = !DILocation(line: 151, column: 31, scope: !115)
!117 = !DILocation(line: 151, column: 53, scope: !115)
!118 = !DILocation(line: 151, column: 45, scope: !115)
!119 = !DILocation(line: 151, column: 15, scope: !115)
!120 = !DILocation(line: 152, column: 5, scope: !115)
!121 = !DILocation(line: 150, column: 43, scope: !111)
!122 = !DILocation(line: 150, column: 5, scope: !111)
!123 = distinct !{!123, !113, !124, !125}
!124 = !DILocation(line: 152, column: 5, scope: !107)
!125 = !{!"llvm.loop.mustprogress"}
!126 = !DILocation(line: 154, column: 5, scope: !93)
!127 = !DILocation(line: 156, column: 5, scope: !93)
!128 = !DILocalVariable(name: "i", scope: !129, file: !25, line: 157, type: !6)
!129 = distinct !DILexicalBlock(scope: !93, file: !25, line: 157, column: 5)
!130 = !DILocation(line: 157, column: 21, scope: !129)
!131 = !DILocation(line: 157, column: 10, scope: !129)
!132 = !DILocation(line: 157, column: 28, scope: !133)
!133 = distinct !DILexicalBlock(scope: !129, file: !25, line: 157, column: 5)
!134 = !DILocation(line: 157, column: 30, scope: !133)
!135 = !DILocation(line: 157, column: 5, scope: !129)
!136 = !DILocation(line: 158, column: 30, scope: !137)
!137 = distinct !DILexicalBlock(scope: !133, file: !25, line: 157, column: 47)
!138 = !DILocation(line: 158, column: 28, scope: !137)
!139 = !DILocation(line: 158, column: 15, scope: !137)
!140 = !DILocation(line: 159, column: 5, scope: !137)
!141 = !DILocation(line: 157, column: 43, scope: !133)
!142 = !DILocation(line: 157, column: 5, scope: !133)
!143 = distinct !{!143, !135, !144, !125}
!144 = !DILocation(line: 159, column: 5, scope: !129)
!145 = !DILocation(line: 166, column: 5, scope: !93)
!146 = !DILocation(line: 167, column: 5, scope: !93)
!147 = !DILocation(line: 169, column: 5, scope: !93)
!148 = distinct !DISubprogram(name: "verification_loop_bound", scope: !149, file: !149, line: 79, type: !150, scopeLine: 80, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!149 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!150 = !DISubroutineType(types: !151)
!151 = !{null, !58}
!152 = !DILocalVariable(name: "bound", arg: 1, scope: !148, file: !149, line: 79, type: !58)
!153 = !DILocation(line: 79, column: 35, scope: !148)
!154 = !DILocation(line: 81, column: 27, scope: !148)
!155 = !DILocation(line: 81, column: 5, scope: !148)
!156 = !DILocation(line: 82, column: 1, scope: !148)
!157 = distinct !DISubprogram(name: "run", scope: !25, file: !25, line: 112, type: !158, scopeLine: 113, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!158 = !DISubroutineType(types: !159)
!159 = !{!5, !5}
!160 = !DILocalVariable(name: "arg", arg: 1, scope: !157, file: !25, line: 112, type: !5)
!161 = !DILocation(line: 112, column: 11, scope: !157)
!162 = !DILocalVariable(name: "tid", scope: !157, file: !25, line: 114, type: !58)
!163 = !DILocation(line: 114, column: 15, scope: !157)
!164 = !DILocation(line: 114, column: 33, scope: !157)
!165 = !DILocation(line: 114, column: 21, scope: !157)
!166 = !DILocation(line: 118, column: 5, scope: !157)
!167 = !DILocalVariable(name: "i", scope: !168, file: !25, line: 119, type: !96)
!168 = distinct !DILexicalBlock(scope: !157, file: !25, line: 119, column: 5)
!169 = !DILocation(line: 119, column: 14, scope: !168)
!170 = !DILocation(line: 119, column: 10, scope: !168)
!171 = !DILocation(line: 119, column: 21, scope: !172)
!172 = distinct !DILexicalBlock(scope: !168, file: !25, line: 119, column: 5)
!173 = !DILocation(line: 119, column: 23, scope: !172)
!174 = !DILocation(line: 119, column: 28, scope: !172)
!175 = !DILocation(line: 119, column: 31, scope: !172)
!176 = !DILocation(line: 0, scope: !172)
!177 = !DILocation(line: 119, column: 5, scope: !168)
!178 = !DILocation(line: 123, column: 9, scope: !179)
!179 = distinct !DILexicalBlock(scope: !172, file: !25, line: 119, column: 63)
!180 = !DILocalVariable(name: "j", scope: !181, file: !25, line: 124, type: !96)
!181 = distinct !DILexicalBlock(scope: !179, file: !25, line: 124, column: 9)
!182 = !DILocation(line: 124, column: 18, scope: !181)
!183 = !DILocation(line: 124, column: 14, scope: !181)
!184 = !DILocation(line: 124, column: 25, scope: !185)
!185 = distinct !DILexicalBlock(scope: !181, file: !25, line: 124, column: 9)
!186 = !DILocation(line: 124, column: 27, scope: !185)
!187 = !DILocation(line: 124, column: 32, scope: !185)
!188 = !DILocation(line: 124, column: 35, scope: !185)
!189 = !DILocation(line: 0, scope: !185)
!190 = !DILocation(line: 124, column: 9, scope: !181)
!191 = !DILocation(line: 125, column: 21, scope: !192)
!192 = distinct !DILexicalBlock(scope: !185, file: !25, line: 124, column: 67)
!193 = !DILocation(line: 125, column: 13, scope: !192)
!194 = !DILocation(line: 126, column: 13, scope: !192)
!195 = !DILocation(line: 127, column: 9, scope: !192)
!196 = !DILocation(line: 124, column: 63, scope: !185)
!197 = !DILocation(line: 124, column: 9, scope: !185)
!198 = distinct !{!198, !190, !199, !125}
!199 = !DILocation(line: 127, column: 9, scope: !181)
!200 = !DILocation(line: 128, column: 9, scope: !179)
!201 = !DILocalVariable(name: "j", scope: !202, file: !25, line: 129, type: !96)
!202 = distinct !DILexicalBlock(scope: !179, file: !25, line: 129, column: 9)
!203 = !DILocation(line: 129, column: 18, scope: !202)
!204 = !DILocation(line: 129, column: 14, scope: !202)
!205 = !DILocation(line: 129, column: 25, scope: !206)
!206 = distinct !DILexicalBlock(scope: !202, file: !25, line: 129, column: 9)
!207 = !DILocation(line: 129, column: 27, scope: !206)
!208 = !DILocation(line: 129, column: 32, scope: !206)
!209 = !DILocation(line: 129, column: 35, scope: !206)
!210 = !DILocation(line: 0, scope: !206)
!211 = !DILocation(line: 129, column: 9, scope: !202)
!212 = !DILocation(line: 130, column: 21, scope: !213)
!213 = distinct !DILexicalBlock(scope: !206, file: !25, line: 129, column: 67)
!214 = !DILocation(line: 130, column: 13, scope: !213)
!215 = !DILocation(line: 131, column: 9, scope: !213)
!216 = !DILocation(line: 129, column: 63, scope: !206)
!217 = !DILocation(line: 129, column: 9, scope: !206)
!218 = distinct !{!218, !211, !219, !125}
!219 = !DILocation(line: 131, column: 9, scope: !202)
!220 = !DILocation(line: 132, column: 5, scope: !179)
!221 = !DILocation(line: 119, column: 59, scope: !172)
!222 = !DILocation(line: 119, column: 5, scope: !172)
!223 = distinct !{!223, !177, !224, !125}
!224 = !DILocation(line: 132, column: 5, scope: !168)
!225 = !DILocation(line: 133, column: 5, scope: !157)
!226 = distinct !DISubprogram(name: "acquire", scope: !46, file: !46, line: 21, type: !150, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!227 = !DILocalVariable(name: "tid", arg: 1, scope: !226, file: !46, line: 21, type: !58)
!228 = !DILocation(line: 21, column: 19, scope: !226)
!229 = !DILocation(line: 23, column: 9, scope: !230)
!230 = distinct !DILexicalBlock(scope: !226, file: !46, line: 23, column: 9)
!231 = !DILocation(line: 23, column: 13, scope: !230)
!232 = !DILocation(line: 23, column: 9, scope: !226)
!233 = !DILocalVariable(name: "acquired", scope: !234, file: !46, line: 25, type: !235)
!234 = distinct !DILexicalBlock(scope: !230, file: !46, line: 23, column: 30)
!235 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 44, baseType: !236)
!236 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!237 = !DILocation(line: 25, column: 17, scope: !234)
!238 = !DILocation(line: 25, column: 61, scope: !234)
!239 = !DILocation(line: 25, column: 55, scope: !234)
!240 = !DILocation(line: 25, column: 28, scope: !234)
!241 = !DILocation(line: 26, column: 29, scope: !234)
!242 = !DILocation(line: 26, column: 9, scope: !234)
!243 = !DILocation(line: 30, column: 5, scope: !234)
!244 = !DILocation(line: 31, column: 39, scope: !245)
!245 = distinct !DILexicalBlock(scope: !230, file: !46, line: 30, column: 12)
!246 = !DILocation(line: 31, column: 33, scope: !245)
!247 = !DILocation(line: 31, column: 9, scope: !245)
!248 = !DILocation(line: 33, column: 1, scope: !226)
!249 = distinct !DISubprogram(name: "hemlock_tryacquire", scope: !13, file: !13, line: 59, type: !250, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!250 = !DISubroutineType(types: !251)
!251 = !{!96, !252, !11}
!252 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!253 = !DILocalVariable(name: "l", arg: 1, scope: !249, file: !13, line: 59, type: !252)
!254 = !DILocation(line: 59, column: 31, scope: !249)
!255 = !DILocalVariable(name: "node", arg: 2, scope: !249, file: !13, line: 59, type: !11)
!256 = !DILocation(line: 59, column: 46, scope: !249)
!257 = !DILocalVariable(name: "pred", scope: !249, file: !13, line: 61, type: !11)
!258 = !DILocation(line: 61, column: 17, scope: !249)
!259 = !DILocation(line: 63, column: 27, scope: !249)
!260 = !DILocation(line: 63, column: 33, scope: !249)
!261 = !DILocation(line: 63, column: 5, scope: !249)
!262 = !DILocation(line: 64, column: 50, scope: !249)
!263 = !DILocation(line: 64, column: 53, scope: !249)
!264 = !DILocation(line: 64, column: 65, scope: !249)
!265 = !DILocation(line: 64, column: 26, scope: !249)
!266 = !DILocation(line: 64, column: 10, scope: !249)
!267 = !DILocation(line: 65, column: 12, scope: !249)
!268 = !DILocation(line: 65, column: 17, scope: !249)
!269 = !DILocation(line: 65, column: 5, scope: !249)
!270 = distinct !DISubprogram(name: "verification_assume", scope: !149, file: !149, line: 23, type: !271, scopeLine: 24, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!271 = !DISubroutineType(types: !272)
!272 = !{null, !235}
!273 = !DILocalVariable(name: "cond", arg: 1, scope: !270, file: !149, line: 23, type: !235)
!274 = !DILocation(line: 23, column: 29, scope: !270)
!275 = !DILocation(line: 25, column: 23, scope: !270)
!276 = !DILocation(line: 25, column: 5, scope: !270)
!277 = !DILocation(line: 26, column: 1, scope: !270)
!278 = distinct !DISubprogram(name: "hemlock_acquire", scope: !13, file: !13, line: 75, type: !279, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!279 = !DISubroutineType(types: !280)
!280 = !{null, !252, !11}
!281 = !DILocalVariable(name: "l", arg: 1, scope: !278, file: !13, line: 75, type: !252)
!282 = !DILocation(line: 75, column: 28, scope: !278)
!283 = !DILocalVariable(name: "node", arg: 2, scope: !278, file: !13, line: 75, type: !11)
!284 = !DILocation(line: 75, column: 43, scope: !278)
!285 = !DILocalVariable(name: "pred", scope: !278, file: !13, line: 77, type: !11)
!286 = !DILocation(line: 77, column: 17, scope: !278)
!287 = !DILocation(line: 79, column: 27, scope: !278)
!288 = !DILocation(line: 79, column: 33, scope: !278)
!289 = !DILocation(line: 79, column: 5, scope: !278)
!290 = !DILocation(line: 80, column: 43, scope: !278)
!291 = !DILocation(line: 80, column: 46, scope: !278)
!292 = !DILocation(line: 80, column: 52, scope: !278)
!293 = !DILocation(line: 80, column: 26, scope: !278)
!294 = !DILocation(line: 80, column: 10, scope: !278)
!295 = !DILocation(line: 81, column: 9, scope: !296)
!296 = distinct !DILexicalBlock(scope: !278, file: !13, line: 81, column: 9)
!297 = !DILocation(line: 81, column: 14, scope: !296)
!298 = !DILocation(line: 81, column: 9, scope: !278)
!299 = !DILocation(line: 82, column: 9, scope: !300)
!300 = distinct !DILexicalBlock(scope: !296, file: !13, line: 81, column: 23)
!301 = !DILocation(line: 86, column: 30, scope: !278)
!302 = !DILocation(line: 86, column: 36, scope: !278)
!303 = !DILocation(line: 86, column: 43, scope: !278)
!304 = !DILocation(line: 86, column: 5, scope: !278)
!305 = !DILocation(line: 87, column: 27, scope: !278)
!306 = !DILocation(line: 87, column: 33, scope: !278)
!307 = !DILocation(line: 87, column: 5, scope: !278)
!308 = !DILocation(line: 92, column: 1, scope: !278)
!309 = distinct !DISubprogram(name: "release", scope: !46, file: !46, line: 36, type: !150, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!310 = !DILocalVariable(name: "tid", arg: 1, scope: !309, file: !46, line: 36, type: !58)
!311 = !DILocation(line: 36, column: 19, scope: !309)
!312 = !DILocation(line: 38, column: 35, scope: !309)
!313 = !DILocation(line: 38, column: 29, scope: !309)
!314 = !DILocation(line: 38, column: 5, scope: !309)
!315 = !DILocation(line: 39, column: 1, scope: !309)
!316 = distinct !DISubprogram(name: "hemlock_release", scope: !13, file: !13, line: 101, type: !279, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!317 = !DILocalVariable(name: "l", arg: 1, scope: !316, file: !13, line: 101, type: !252)
!318 = !DILocation(line: 101, column: 28, scope: !316)
!319 = !DILocalVariable(name: "node", arg: 2, scope: !316, file: !13, line: 101, type: !11)
!320 = !DILocation(line: 101, column: 43, scope: !316)
!321 = !DILocation(line: 103, column: 30, scope: !322)
!322 = distinct !DILexicalBlock(scope: !316, file: !13, line: 103, column: 9)
!323 = !DILocation(line: 103, column: 33, scope: !322)
!324 = !DILocation(line: 103, column: 9, scope: !322)
!325 = !DILocation(line: 103, column: 42, scope: !322)
!326 = !DILocation(line: 103, column: 39, scope: !322)
!327 = !DILocation(line: 103, column: 47, scope: !322)
!328 = !DILocation(line: 104, column: 33, scope: !322)
!329 = !DILocation(line: 104, column: 36, scope: !322)
!330 = !DILocation(line: 104, column: 42, scope: !322)
!331 = !DILocation(line: 104, column: 9, scope: !322)
!332 = !DILocation(line: 104, column: 57, scope: !322)
!333 = !DILocation(line: 104, column: 54, scope: !322)
!334 = !DILocation(line: 103, column: 9, scope: !316)
!335 = !DILocation(line: 105, column: 9, scope: !336)
!336 = distinct !DILexicalBlock(scope: !322, file: !13, line: 104, column: 63)
!337 = !DILocation(line: 107, column: 27, scope: !316)
!338 = !DILocation(line: 107, column: 33, scope: !316)
!339 = !DILocation(line: 107, column: 40, scope: !316)
!340 = !DILocation(line: 107, column: 5, scope: !316)
!341 = !DILocation(line: 110, column: 30, scope: !316)
!342 = !DILocation(line: 110, column: 36, scope: !316)
!343 = !DILocation(line: 110, column: 5, scope: !316)
!344 = !DILocation(line: 120, column: 1, scope: !316)
!345 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !346, file: !346, line: 576, type: !347, scopeLine: 577, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!346 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!347 = !DISubroutineType(types: !348)
!348 = !{null, !349, !5}
!349 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!350 = !DILocalVariable(name: "a", arg: 1, scope: !345, file: !346, line: 576, type: !349)
!351 = !DILocation(line: 576, column: 36, scope: !345)
!352 = !DILocalVariable(name: "v", arg: 2, scope: !345, file: !346, line: 576, type: !5)
!353 = !DILocation(line: 576, column: 45, scope: !345)
!354 = !DILocation(line: 578, column: 5, scope: !345)
!355 = !{i64 2147943742}
!356 = !DILocation(line: 579, column: 23, scope: !345)
!357 = !DILocation(line: 579, column: 26, scope: !345)
!358 = !DILocation(line: 579, column: 30, scope: !345)
!359 = !DILocation(line: 579, column: 5, scope: !345)
!360 = !DILocation(line: 580, column: 5, scope: !345)
!361 = !{i64 2147943788}
!362 = !DILocation(line: 581, column: 1, scope: !345)
!363 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_acq", scope: !346, file: !346, line: 1314, type: !364, scopeLine: 1315, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!364 = !DISubroutineType(types: !365)
!365 = !{!5, !349, !5, !5}
!366 = !DILocalVariable(name: "a", arg: 1, scope: !363, file: !346, line: 1314, type: !349)
!367 = !DILocation(line: 1314, column: 38, scope: !363)
!368 = !DILocalVariable(name: "e", arg: 2, scope: !363, file: !346, line: 1314, type: !5)
!369 = !DILocation(line: 1314, column: 47, scope: !363)
!370 = !DILocalVariable(name: "v", arg: 3, scope: !363, file: !346, line: 1314, type: !5)
!371 = !DILocation(line: 1314, column: 56, scope: !363)
!372 = !DILocalVariable(name: "exp", scope: !363, file: !346, line: 1316, type: !5)
!373 = !DILocation(line: 1316, column: 11, scope: !363)
!374 = !DILocation(line: 1316, column: 25, scope: !363)
!375 = !DILocation(line: 1317, column: 5, scope: !363)
!376 = !{i64 2147947774}
!377 = !DILocation(line: 1318, column: 34, scope: !363)
!378 = !DILocation(line: 1318, column: 37, scope: !363)
!379 = !DILocation(line: 1318, column: 55, scope: !363)
!380 = !DILocation(line: 1318, column: 5, scope: !363)
!381 = !DILocation(line: 1321, column: 5, scope: !363)
!382 = !{i64 2147947828}
!383 = !DILocation(line: 1322, column: 12, scope: !363)
!384 = !DILocation(line: 1322, column: 5, scope: !363)
!385 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !346, file: !346, line: 893, type: !386, scopeLine: 894, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!386 = !DISubroutineType(types: !387)
!387 = !{!5, !349, !5}
!388 = !DILocalVariable(name: "a", arg: 1, scope: !385, file: !346, line: 893, type: !349)
!389 = !DILocation(line: 893, column: 31, scope: !385)
!390 = !DILocalVariable(name: "v", arg: 2, scope: !385, file: !346, line: 893, type: !5)
!391 = !DILocation(line: 893, column: 40, scope: !385)
!392 = !DILocation(line: 895, column: 5, scope: !385)
!393 = !{i64 2147945506}
!394 = !DILocalVariable(name: "tmp", scope: !385, file: !346, line: 896, type: !5)
!395 = !DILocation(line: 896, column: 11, scope: !385)
!396 = !DILocation(line: 897, column: 10, scope: !385)
!397 = !DILocation(line: 897, column: 13, scope: !385)
!398 = !DILocation(line: 897, column: 25, scope: !385)
!399 = !DILocation(line: 896, column: 25, scope: !385)
!400 = !DILocation(line: 898, column: 5, scope: !385)
!401 = !{i64 2147945552}
!402 = !DILocation(line: 899, column: 12, scope: !385)
!403 = !DILocation(line: 899, column: 5, scope: !385)
!404 = distinct !DISubprogram(name: "vatomicptr_await_eq_acq", scope: !405, file: !405, line: 4492, type: !386, scopeLine: 4493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!405 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!406 = !DILocalVariable(name: "a", arg: 1, scope: !404, file: !405, line: 4492, type: !349)
!407 = !DILocation(line: 4492, column: 39, scope: !404)
!408 = !DILocalVariable(name: "c", arg: 2, scope: !404, file: !405, line: 4492, type: !5)
!409 = !DILocation(line: 4492, column: 48, scope: !404)
!410 = !DILocalVariable(name: "ret", scope: !404, file: !405, line: 4494, type: !5)
!411 = !DILocation(line: 4494, column: 11, scope: !404)
!412 = !DILocation(line: 4494, column: 17, scope: !404)
!413 = !DILocalVariable(name: "o", scope: !404, file: !405, line: 4495, type: !5)
!414 = !DILocation(line: 4495, column: 11, scope: !404)
!415 = !DILocation(line: 4496, column: 5, scope: !416)
!416 = distinct !DILexicalBlock(scope: !404, file: !405, line: 4496, column: 5)
!417 = !DILocation(line: 4496, column: 5, scope: !418)
!418 = distinct !DILexicalBlock(scope: !416, file: !405, line: 4496, column: 5)
!419 = !DILocation(line: 4497, column: 9, scope: !420)
!420 = distinct !DILexicalBlock(scope: !418, file: !405, line: 4496, column: 53)
!421 = !DILocation(line: 4497, column: 9, scope: !422)
!422 = distinct !DILexicalBlock(scope: !420, file: !405, line: 4497, column: 9)
!423 = !DILocation(line: 4498, column: 15, scope: !420)
!424 = !DILocation(line: 4498, column: 13, scope: !420)
!425 = !DILocation(line: 4499, column: 5, scope: !420)
!426 = distinct !{!426, !415, !427, !125}
!427 = !DILocation(line: 4499, column: 5, scope: !416)
!428 = !DILocation(line: 4500, column: 12, scope: !404)
!429 = !DILocation(line: 4500, column: 5, scope: !404)
!430 = distinct !DISubprogram(name: "verification_loop_begin", scope: !149, file: !149, line: 28, type: !72, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!431 = !DILocation(line: 31, column: 1, scope: !430)
!432 = distinct !DISubprogram(name: "verification_spin_start", scope: !149, file: !149, line: 33, type: !72, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!433 = !DILocation(line: 36, column: 1, scope: !432)
!434 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !346, file: !346, line: 321, type: !435, scopeLine: 322, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!435 = !DISubroutineType(types: !436)
!436 = !{!5, !349}
!437 = !DILocalVariable(name: "a", arg: 1, scope: !434, file: !346, line: 321, type: !349)
!438 = !DILocation(line: 321, column: 35, scope: !434)
!439 = !DILocation(line: 323, column: 5, scope: !434)
!440 = !{i64 2147942146}
!441 = !DILocalVariable(name: "tmp", scope: !434, file: !346, line: 324, type: !5)
!442 = !DILocation(line: 324, column: 11, scope: !434)
!443 = !DILocation(line: 325, column: 10, scope: !434)
!444 = !DILocation(line: 325, column: 13, scope: !434)
!445 = !DILocation(line: 324, column: 25, scope: !434)
!446 = !DILocation(line: 326, column: 5, scope: !434)
!447 = !{i64 2147942192}
!448 = !DILocation(line: 327, column: 12, scope: !434)
!449 = !DILocation(line: 327, column: 5, scope: !434)
!450 = distinct !DISubprogram(name: "verification_spin_end", scope: !149, file: !149, line: 38, type: !451, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!451 = !DISubroutineType(types: !452)
!452 = !{null, !96}
!453 = !DILocalVariable(name: "v", arg: 1, scope: !450, file: !149, line: 38, type: !96)
!454 = !DILocation(line: 38, column: 27, scope: !450)
!455 = !DILocation(line: 41, column: 1, scope: !450)
!456 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !346, file: !346, line: 336, type: !435, scopeLine: 337, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!457 = !DILocalVariable(name: "a", arg: 1, scope: !456, file: !346, line: 336, type: !349)
!458 = !DILocation(line: 336, column: 35, scope: !456)
!459 = !DILocation(line: 338, column: 5, scope: !456)
!460 = !{i64 2147942230}
!461 = !DILocalVariable(name: "tmp", scope: !456, file: !346, line: 339, type: !5)
!462 = !DILocation(line: 339, column: 11, scope: !456)
!463 = !DILocation(line: 340, column: 10, scope: !456)
!464 = !DILocation(line: 340, column: 13, scope: !456)
!465 = !DILocation(line: 339, column: 25, scope: !456)
!466 = !DILocation(line: 341, column: 5, scope: !456)
!467 = !{i64 2147942276}
!468 = !DILocation(line: 342, column: 12, scope: !456)
!469 = !DILocation(line: 342, column: 5, scope: !456)
!470 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !346, file: !346, line: 1331, type: !364, scopeLine: 1332, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!471 = !DILocalVariable(name: "a", arg: 1, scope: !470, file: !346, line: 1331, type: !349)
!472 = !DILocation(line: 1331, column: 38, scope: !470)
!473 = !DILocalVariable(name: "e", arg: 2, scope: !470, file: !346, line: 1331, type: !5)
!474 = !DILocation(line: 1331, column: 47, scope: !470)
!475 = !DILocalVariable(name: "v", arg: 3, scope: !470, file: !346, line: 1331, type: !5)
!476 = !DILocation(line: 1331, column: 56, scope: !470)
!477 = !DILocalVariable(name: "exp", scope: !470, file: !346, line: 1333, type: !5)
!478 = !DILocation(line: 1333, column: 11, scope: !470)
!479 = !DILocation(line: 1333, column: 25, scope: !470)
!480 = !DILocation(line: 1334, column: 5, scope: !470)
!481 = !{i64 2147947866}
!482 = !DILocation(line: 1335, column: 34, scope: !470)
!483 = !DILocation(line: 1335, column: 37, scope: !470)
!484 = !DILocation(line: 1335, column: 55, scope: !470)
!485 = !DILocation(line: 1335, column: 5, scope: !470)
!486 = !DILocation(line: 1338, column: 5, scope: !470)
!487 = !{i64 2147947920}
!488 = !DILocation(line: 1339, column: 12, scope: !470)
!489 = !DILocation(line: 1339, column: 5, scope: !470)
!490 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !346, file: !346, line: 563, type: !347, scopeLine: 564, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!491 = !DILocalVariable(name: "a", arg: 1, scope: !490, file: !346, line: 563, type: !349)
!492 = !DILocation(line: 563, column: 36, scope: !490)
!493 = !DILocalVariable(name: "v", arg: 2, scope: !490, file: !346, line: 563, type: !5)
!494 = !DILocation(line: 563, column: 45, scope: !490)
!495 = !DILocation(line: 565, column: 5, scope: !490)
!496 = !{i64 2147943658}
!497 = !DILocation(line: 566, column: 23, scope: !490)
!498 = !DILocation(line: 566, column: 26, scope: !490)
!499 = !DILocation(line: 566, column: 30, scope: !490)
!500 = !DILocation(line: 566, column: 5, scope: !490)
!501 = !DILocation(line: 567, column: 5, scope: !490)
!502 = !{i64 2147943704}
!503 = !DILocation(line: 568, column: 1, scope: !490)
!504 = distinct !DISubprogram(name: "vatomicptr_await_eq_rlx", scope: !405, file: !405, line: 4509, type: !386, scopeLine: 4510, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!505 = !DILocalVariable(name: "a", arg: 1, scope: !504, file: !405, line: 4509, type: !349)
!506 = !DILocation(line: 4509, column: 39, scope: !504)
!507 = !DILocalVariable(name: "c", arg: 2, scope: !504, file: !405, line: 4509, type: !5)
!508 = !DILocation(line: 4509, column: 48, scope: !504)
!509 = !DILocalVariable(name: "ret", scope: !504, file: !405, line: 4511, type: !5)
!510 = !DILocation(line: 4511, column: 11, scope: !504)
!511 = !DILocation(line: 4511, column: 17, scope: !504)
!512 = !DILocalVariable(name: "o", scope: !504, file: !405, line: 4512, type: !5)
!513 = !DILocation(line: 4512, column: 11, scope: !504)
!514 = !DILocation(line: 4513, column: 5, scope: !515)
!515 = distinct !DILexicalBlock(scope: !504, file: !405, line: 4513, column: 5)
!516 = !DILocation(line: 4513, column: 5, scope: !517)
!517 = distinct !DILexicalBlock(scope: !515, file: !405, line: 4513, column: 5)
!518 = !DILocation(line: 4514, column: 9, scope: !519)
!519 = distinct !DILexicalBlock(scope: !517, file: !405, line: 4513, column: 53)
!520 = !DILocation(line: 4514, column: 9, scope: !521)
!521 = distinct !DILexicalBlock(scope: !519, file: !405, line: 4514, column: 9)
!522 = !DILocation(line: 4515, column: 15, scope: !519)
!523 = !DILocation(line: 4515, column: 13, scope: !519)
!524 = !DILocation(line: 4516, column: 5, scope: !519)
!525 = distinct !{!525, !514, !526, !125}
!526 = !DILocation(line: 4516, column: 5, scope: !515)
!527 = !DILocation(line: 4517, column: 12, scope: !504)
!528 = !DILocation(line: 4517, column: 5, scope: !504)
