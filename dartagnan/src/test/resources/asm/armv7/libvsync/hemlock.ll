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
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !30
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
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !84
  unreachable, !dbg !84

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !88
  %8 = icmp eq i32 %7, 4, !dbg !88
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
    #dbg_declare(ptr %2, !98, !DIExpression(), !103)
  call void @init(), !dbg !104
    #dbg_declare(ptr %3, !105, !DIExpression(), !107)
  store i32 0, ptr %3, align 4, !dbg !107
  br label %5, !dbg !108

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !109
  %7 = icmp ult i32 %6, 3, !dbg !111
  br i1 %7, label %8, label %17, !dbg !112

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !113
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !115
  %11 = load i32, ptr %3, align 4, !dbg !116
  %12 = inttoptr i32 %11 to ptr, !dbg !117
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !118
  br label %14, !dbg !119

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !120
  %16 = add i32 %15, 1, !dbg !120
  store i32 %16, ptr %3, align 4, !dbg !120
  br label %5, !dbg !121, !llvm.loop !122

17:                                               ; preds = %5
  call void @post(), !dbg !125
    #dbg_declare(ptr %4, !126, !DIExpression(), !128)
  store i32 0, ptr %4, align 4, !dbg !128
  br label %18, !dbg !129

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !130
  %20 = icmp ult i32 %19, 3, !dbg !132
  br i1 %20, label %21, label %29, !dbg !133

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !134
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !136
  %24 = load i32, ptr %23, align 4, !dbg !136
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !137
  br label %26, !dbg !138

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !139
  %28 = add i32 %27, 1, !dbg !139
  store i32 %28, ptr %4, align 4, !dbg !139
  br label %18, !dbg !140, !llvm.loop !141

29:                                               ; preds = %18
  call void @check(), !dbg !143
  call void @fini(), !dbg !144
  ret i32 0, !dbg !145
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !146 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !149, !DIExpression(), !150)
    #dbg_declare(ptr %3, !151, !DIExpression(), !152)
  %7 = load ptr, ptr %2, align 4, !dbg !153
  %8 = ptrtoint ptr %7 to i32, !dbg !154
  store i32 %8, ptr %3, align 4, !dbg !152
    #dbg_declare(ptr %4, !155, !DIExpression(), !157)
  store i32 0, ptr %4, align 4, !dbg !157
  br label %9, !dbg !158

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !159
  %11 = icmp eq i32 %10, 0, !dbg !161
  br i1 %11, label %21, label %12, !dbg !162

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !163
  %14 = icmp eq i32 %13, 1, !dbg !163
  br i1 %14, label %15, label %19, !dbg !163

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !163
  %17 = add i32 %16, 1, !dbg !163
  %18 = icmp ult i32 %17, 2, !dbg !163
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !164
  br label %21, !dbg !162

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !165

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !166, !DIExpression(), !169)
  store i32 0, ptr %5, align 4, !dbg !169
  br label %24, !dbg !170

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !171
  %26 = icmp eq i32 %25, 0, !dbg !173
  br i1 %26, label %36, label %27, !dbg !174

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !175
  %29 = icmp eq i32 %28, 1, !dbg !175
  br i1 %29, label %30, label %34, !dbg !175

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !175
  %32 = add i32 %31, 1, !dbg !175
  %33 = icmp ult i32 %32, 1, !dbg !175
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !176
  br label %36, !dbg !174

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !177

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !178
  call void @acquire(i32 noundef %39), !dbg !180
  call void @cs(), !dbg !181
  br label %40, !dbg !182

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !183
  %42 = add nsw i32 %41, 1, !dbg !183
  store i32 %42, ptr %5, align 4, !dbg !183
  br label %24, !dbg !184, !llvm.loop !185

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !187, !DIExpression(), !189)
  store i32 0, ptr %6, align 4, !dbg !189
  br label %44, !dbg !190

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !191
  %46 = icmp eq i32 %45, 0, !dbg !193
  br i1 %46, label %56, label %47, !dbg !194

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !195
  %49 = icmp eq i32 %48, 1, !dbg !195
  br i1 %49, label %50, label %54, !dbg !195

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !195
  %52 = add i32 %51, 1, !dbg !195
  %53 = icmp ult i32 %52, 1, !dbg !195
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !196
  br label %56, !dbg !194

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !197

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !198
  call void @release(i32 noundef %59), !dbg !200
  br label %60, !dbg !201

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !202
  %62 = add nsw i32 %61, 1, !dbg !202
  store i32 %62, ptr %6, align 4, !dbg !202
  br label %44, !dbg !203, !llvm.loop !204

63:                                               ; preds = %56
  br label %64, !dbg !206

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !207
  %66 = add nsw i32 %65, 1, !dbg !207
  store i32 %66, ptr %4, align 4, !dbg !207
  br label %9, !dbg !208, !llvm.loop !209

67:                                               ; preds = %21
  ret ptr null, !dbg !211
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !212 {
  %2 = alloca i32, align 4
  %3 = alloca i8, align 1
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !215, !DIExpression(), !216)
  %4 = load i32, ptr %2, align 4, !dbg !217
  %5 = icmp eq i32 %4, 2, !dbg !219
  br i1 %5, label %6, label %14, !dbg !220

6:                                                ; preds = %1
    #dbg_declare(ptr %3, !221, !DIExpression(), !225)
  %7 = load i32, ptr %2, align 4, !dbg !226
  %8 = getelementptr inbounds [3 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %7, !dbg !227
  %9 = call i32 @hemlock_tryacquire(ptr noundef @lock, ptr noundef %8), !dbg !228
  %10 = icmp ne i32 %9, 0, !dbg !228
  %11 = zext i1 %10 to i8, !dbg !225
  store i8 %11, ptr %3, align 1, !dbg !225
  %12 = load i8, ptr %3, align 1, !dbg !229
  %13 = trunc i8 %12 to i1, !dbg !229
  call void @verification_assume(i1 noundef zeroext %13), !dbg !230
  br label %17, !dbg !231

14:                                               ; preds = %1
  %15 = load i32, ptr %2, align 4, !dbg !232
  %16 = getelementptr inbounds [3 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %15, !dbg !234
  call void @hemlock_acquire(ptr noundef @lock, ptr noundef %16), !dbg !235
  br label %17

17:                                               ; preds = %14, %6
  ret void, !dbg !236
}

; Function Attrs: noinline nounwind optnone
define internal i32 @hemlock_tryacquire(ptr noundef %0, ptr noundef %1) #0 !dbg !237 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !241, !DIExpression(), !242)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !243, !DIExpression(), !244)
    #dbg_declare(ptr %5, !245, !DIExpression(), !246)
  store ptr null, ptr %5, align 4, !dbg !246
  %6 = load ptr, ptr %4, align 4, !dbg !247
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0, !dbg !248
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !249
  %8 = load ptr, ptr %3, align 4, !dbg !250
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0, !dbg !251
  %10 = load ptr, ptr %4, align 4, !dbg !252
  %11 = call ptr @vatomicptr_cmpxchg_acq(ptr noundef %9, ptr noundef null, ptr noundef %10), !dbg !253
  store ptr %11, ptr %5, align 4, !dbg !254
  %12 = load ptr, ptr %5, align 4, !dbg !255
  %13 = icmp eq ptr %12, null, !dbg !256
  %14 = zext i1 %13 to i32, !dbg !256
  ret i32 %14, !dbg !257
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_assume(i1 noundef zeroext %0) #0 !dbg !258 {
  %2 = alloca i8, align 1
  %3 = zext i1 %0 to i8
  store i8 %3, ptr %2, align 1
    #dbg_declare(ptr %2, !262, !DIExpression(), !263)
  %4 = load i8, ptr %2, align 1, !dbg !264
  %5 = trunc i8 %4 to i1, !dbg !264
  %6 = zext i1 %5 to i32, !dbg !264
  call void @__VERIFIER_assume(i32 noundef %6), !dbg !265
  ret void, !dbg !266
}

; Function Attrs: noinline nounwind optnone
define internal void @hemlock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !267 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !270, !DIExpression(), !271)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !272, !DIExpression(), !273)
    #dbg_declare(ptr %5, !274, !DIExpression(), !275)
  store ptr null, ptr %5, align 4, !dbg !275
  %6 = load ptr, ptr %4, align 4, !dbg !276
  %7 = getelementptr inbounds %struct.hem_node_s, ptr %6, i32 0, i32 0, !dbg !277
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !278
  %8 = load ptr, ptr %3, align 4, !dbg !279
  %9 = getelementptr inbounds %struct.hemlock_s, ptr %8, i32 0, i32 0, !dbg !280
  %10 = load ptr, ptr %4, align 4, !dbg !281
  %11 = call ptr @vatomicptr_xchg(ptr noundef %9, ptr noundef %10), !dbg !282
  store ptr %11, ptr %5, align 4, !dbg !283
  %12 = load ptr, ptr %5, align 4, !dbg !284
  %13 = icmp eq ptr %12, null, !dbg !286
  br i1 %13, label %14, label %15, !dbg !287

14:                                               ; preds = %2
  br label %22, !dbg !288

15:                                               ; preds = %2
  %16 = load ptr, ptr %5, align 4, !dbg !290
  %17 = getelementptr inbounds %struct.hem_node_s, ptr %16, i32 0, i32 0, !dbg !291
  %18 = load ptr, ptr %3, align 4, !dbg !292
  %19 = call ptr @vatomicptr_await_eq_acq(ptr noundef %17, ptr noundef %18), !dbg !293
  %20 = load ptr, ptr %5, align 4, !dbg !294
  %21 = getelementptr inbounds %struct.hem_node_s, ptr %20, i32 0, i32 0, !dbg !295
  call void @vatomicptr_write_rlx(ptr noundef %21, ptr noundef null), !dbg !296
  br label %22, !dbg !297

22:                                               ; preds = %15, %14
  ret void, !dbg !297
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !298 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !299, !DIExpression(), !300)
  %3 = load i32, ptr %2, align 4, !dbg !301
  %4 = getelementptr inbounds [3 x %struct.hem_node_s], ptr @nodes, i32 0, i32 %3, !dbg !302
  call void @hemlock_release(ptr noundef @lock, ptr noundef %4), !dbg !303
  ret void, !dbg !304
}

; Function Attrs: noinline nounwind optnone
define internal void @hemlock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !305 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !306, !DIExpression(), !307)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !308, !DIExpression(), !309)
  %5 = load ptr, ptr %3, align 4, !dbg !310
  %6 = getelementptr inbounds %struct.hemlock_s, ptr %5, i32 0, i32 0, !dbg !312
  %7 = call ptr @vatomicptr_read_rlx(ptr noundef %6), !dbg !313
  %8 = load ptr, ptr %4, align 4, !dbg !314
  %9 = icmp eq ptr %7, %8, !dbg !315
  br i1 %9, label %10, label %18, !dbg !316

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 4, !dbg !317
  %12 = getelementptr inbounds %struct.hemlock_s, ptr %11, i32 0, i32 0, !dbg !318
  %13 = load ptr, ptr %4, align 4, !dbg !319
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !320
  %15 = load ptr, ptr %4, align 4, !dbg !321
  %16 = icmp eq ptr %14, %15, !dbg !322
  br i1 %16, label %17, label %18, !dbg !323

17:                                               ; preds = %10
  br label %25, !dbg !324

18:                                               ; preds = %10, %2
  %19 = load ptr, ptr %4, align 4, !dbg !326
  %20 = getelementptr inbounds %struct.hem_node_s, ptr %19, i32 0, i32 0, !dbg !327
  %21 = load ptr, ptr %3, align 4, !dbg !328
  call void @vatomicptr_write_rel(ptr noundef %20, ptr noundef %21), !dbg !329
  %22 = load ptr, ptr %4, align 4, !dbg !330
  %23 = getelementptr inbounds %struct.hem_node_s, ptr %22, i32 0, i32 0, !dbg !331
  %24 = call ptr @vatomicptr_await_eq_rlx(ptr noundef %23, ptr noundef null), !dbg !332
  br label %25, !dbg !333

25:                                               ; preds = %18, %17
  ret void, !dbg !333
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !334 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !339, !DIExpression(), !340)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !341, !DIExpression(), !342)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !343, !srcloc !344
  %6 = load ptr, ptr %3, align 4, !dbg !345
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !346
  %8 = load ptr, ptr %4, align 4, !dbg !347
  store ptr %8, ptr %5, align 4, !dbg !348
  %9 = load i32, ptr %5, align 4, !dbg !348
  store atomic i32 %9, ptr %7 monotonic, align 4, !dbg !348
  call void asm sideeffect "", "~{memory}"() #5, !dbg !349, !srcloc !350
  ret void, !dbg !351
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_acq(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !352 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !355, !DIExpression(), !356)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !357, !DIExpression(), !358)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !359, !DIExpression(), !360)
    #dbg_declare(ptr %7, !361, !DIExpression(), !362)
  %10 = load ptr, ptr %5, align 4, !dbg !363
  store ptr %10, ptr %7, align 4, !dbg !362
  call void asm sideeffect "", "~{memory}"() #5, !dbg !364, !srcloc !365
  %11 = load ptr, ptr %4, align 4, !dbg !366
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !367
  %13 = load ptr, ptr %6, align 4, !dbg !368
  store ptr %13, ptr %8, align 4, !dbg !369
  %14 = load i32, ptr %7, align 4, !dbg !369
  %15 = load i32, ptr %8, align 4, !dbg !369
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !369
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !369
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !369
  br i1 %18, label %20, label %19, !dbg !369

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !369
  br label %20, !dbg !369

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !369
  store i8 %21, ptr %9, align 1, !dbg !369
  %22 = load i8, ptr %9, align 1, !dbg !369
  %23 = trunc i8 %22 to i1, !dbg !369
  call void asm sideeffect "", "~{memory}"() #5, !dbg !370, !srcloc !371
  %24 = load ptr, ptr %7, align 4, !dbg !372
  ret ptr %24, !dbg !373
}

declare void @__VERIFIER_assume(i32 noundef) #3

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !374 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !377, !DIExpression(), !378)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !379, !DIExpression(), !380)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !381, !srcloc !382
    #dbg_declare(ptr %5, !383, !DIExpression(), !384)
  %8 = load ptr, ptr %3, align 4, !dbg !385
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !386
  %10 = load ptr, ptr %4, align 4, !dbg !387
  store ptr %10, ptr %6, align 4, !dbg !388
  %11 = load i32, ptr %6, align 4, !dbg !388
  %12 = atomicrmw xchg ptr %9, i32 %11 seq_cst, align 4, !dbg !388
  store i32 %12, ptr %7, align 4, !dbg !388
  %13 = load ptr, ptr %7, align 4, !dbg !388
  store ptr %13, ptr %5, align 4, !dbg !384
  call void asm sideeffect "", "~{memory}"() #5, !dbg !389, !srcloc !390
  %14 = load ptr, ptr %5, align 4, !dbg !391
  ret ptr %14, !dbg !392
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_eq_acq(ptr noundef %0, ptr noundef %1) #0 !dbg !393 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !399, !DIExpression(), !400)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !401, !DIExpression(), !402)
    #dbg_declare(ptr %5, !403, !DIExpression(), !404)
  %8 = load ptr, ptr %4, align 4, !dbg !405
  store ptr %8, ptr %5, align 4, !dbg !404
    #dbg_declare(ptr %6, !406, !DIExpression(), !407)
  store ptr null, ptr %6, align 4, !dbg !407
    #dbg_declare(ptr %7, !408, !DIExpression(), !410)
  store i32 0, ptr %7, align 4, !dbg !410
  br label %9, !dbg !410

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !411
  %11 = call ptr @vatomicptr_read_acq(ptr noundef %10), !dbg !411
  store ptr %11, ptr %6, align 4, !dbg !411
  %12 = load ptr, ptr %4, align 4, !dbg !411
  %13 = icmp ne ptr %11, %12, !dbg !411
  %14 = zext i1 %13 to i32, !dbg !411
  store i32 %14, ptr %7, align 4, !dbg !411
  %15 = load i32, ptr %7, align 4, !dbg !411
  %16 = icmp ne i32 %15, 0, !dbg !410
  br i1 %16, label %17, label %21, !dbg !410

17:                                               ; preds = %9
  br label %18, !dbg !413

18:                                               ; preds = %17
  br label %19, !dbg !415

19:                                               ; preds = %18
  %20 = load ptr, ptr %6, align 4, !dbg !417
  store ptr %20, ptr %5, align 4, !dbg !418
  br label %9, !dbg !411, !llvm.loop !419

21:                                               ; preds = %9
  %22 = load ptr, ptr %5, align 4, !dbg !421
  ret ptr %22, !dbg !422
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !423 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !426, !DIExpression(), !427)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !428, !srcloc !429
    #dbg_declare(ptr %3, !430, !DIExpression(), !431)
  %5 = load ptr, ptr %2, align 4, !dbg !432
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !433
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !434
  store i32 %7, ptr %4, align 4, !dbg !434
  %8 = load ptr, ptr %4, align 4, !dbg !434
  store ptr %8, ptr %3, align 4, !dbg !431
  call void asm sideeffect "", "~{memory}"() #5, !dbg !435, !srcloc !436
  %9 = load ptr, ptr %3, align 4, !dbg !437
  ret ptr %9, !dbg !438
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !439 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !440, !DIExpression(), !441)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !442, !srcloc !443
    #dbg_declare(ptr %3, !444, !DIExpression(), !445)
  %5 = load ptr, ptr %2, align 4, !dbg !446
  %6 = getelementptr inbounds %struct.vatomicptr_s, ptr %5, i32 0, i32 0, !dbg !447
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !448
  store i32 %7, ptr %4, align 4, !dbg !448
  %8 = load ptr, ptr %4, align 4, !dbg !448
  store ptr %8, ptr %3, align 4, !dbg !445
  call void asm sideeffect "", "~{memory}"() #5, !dbg !449, !srcloc !450
  %9 = load ptr, ptr %3, align 4, !dbg !451
  ret ptr %9, !dbg !452
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !453 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !454, !DIExpression(), !455)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !456, !DIExpression(), !457)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !458, !DIExpression(), !459)
    #dbg_declare(ptr %7, !460, !DIExpression(), !461)
  %10 = load ptr, ptr %5, align 4, !dbg !462
  store ptr %10, ptr %7, align 4, !dbg !461
  call void asm sideeffect "", "~{memory}"() #5, !dbg !463, !srcloc !464
  %11 = load ptr, ptr %4, align 4, !dbg !465
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !466
  %13 = load ptr, ptr %6, align 4, !dbg !467
  store ptr %13, ptr %8, align 4, !dbg !468
  %14 = load i32, ptr %7, align 4, !dbg !468
  %15 = load i32, ptr %8, align 4, !dbg !468
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 release monotonic, align 4, !dbg !468
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !468
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !468
  br i1 %18, label %20, label %19, !dbg !468

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !468
  br label %20, !dbg !468

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !468
  store i8 %21, ptr %9, align 1, !dbg !468
  %22 = load i8, ptr %9, align 1, !dbg !468
  %23 = trunc i8 %22 to i1, !dbg !468
  call void asm sideeffect "", "~{memory}"() #5, !dbg !469, !srcloc !470
  %24 = load ptr, ptr %7, align 4, !dbg !471
  ret ptr %24, !dbg !472
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !473 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !474, !DIExpression(), !475)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !476, !DIExpression(), !477)
  call void asm sideeffect "", "~{memory}"() #5, !dbg !478, !srcloc !479
  %6 = load ptr, ptr %3, align 4, !dbg !480
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !481
  %8 = load ptr, ptr %4, align 4, !dbg !482
  store ptr %8, ptr %5, align 4, !dbg !483
  %9 = load i32, ptr %5, align 4, !dbg !483
  store atomic i32 %9, ptr %7 release, align 4, !dbg !483
  call void asm sideeffect "", "~{memory}"() #5, !dbg !484, !srcloc !485
  ret void, !dbg !486
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_eq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !487 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !488, !DIExpression(), !489)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !490, !DIExpression(), !491)
    #dbg_declare(ptr %5, !492, !DIExpression(), !493)
  %8 = load ptr, ptr %4, align 4, !dbg !494
  store ptr %8, ptr %5, align 4, !dbg !493
    #dbg_declare(ptr %6, !495, !DIExpression(), !496)
  store ptr null, ptr %6, align 4, !dbg !496
    #dbg_declare(ptr %7, !497, !DIExpression(), !499)
  store i32 0, ptr %7, align 4, !dbg !499
  br label %9, !dbg !499

9:                                                ; preds = %19, %2
  %10 = load ptr, ptr %3, align 4, !dbg !500
  %11 = call ptr @vatomicptr_read_rlx(ptr noundef %10), !dbg !500
  store ptr %11, ptr %6, align 4, !dbg !500
  %12 = load ptr, ptr %4, align 4, !dbg !500
  %13 = icmp ne ptr %11, %12, !dbg !500
  %14 = zext i1 %13 to i32, !dbg !500
  store i32 %14, ptr %7, align 4, !dbg !500
  %15 = load i32, ptr %7, align 4, !dbg !500
  %16 = icmp ne i32 %15, 0, !dbg !499
  br i1 %16, label %17, label %21, !dbg !499

17:                                               ; preds = %9
  br label %18, !dbg !502

18:                                               ; preds = %17
  br label %19, !dbg !504

19:                                               ; preds = %18
  %20 = load ptr, ptr %6, align 4, !dbg !506
  store ptr %20, ptr %5, align 4, !dbg !507
  br label %9, !dbg !500, !llvm.loop !508

21:                                               ; preds = %9
  %22 = load ptr, ptr %5, align 4, !dbg !510
  ret ptr %22, !dbg !511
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
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !25, line: 105, type: !58, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !22, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/hemlock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "c89016400c50221a4dd9351a01fab5ae")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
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
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 32)
!22 = !{!23, !30, !35, !39, !44, !51, !0, !56}
!23 = !DIGlobalVariableExpression(var: !24, expr: !DIExpression())
!24 = distinct !DIGlobalVariable(scope: null, file: !25, line: 117, type: !26, isLocal: true, isDefinition: true)
!25 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!26 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 136, elements: !28)
!27 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!28 = !{!29}
!29 = !DISubrange(count: 17)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !25, line: 117, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 408, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 51)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(scope: null, file: !25, line: 117, type: !37, isLocal: true, isDefinition: true)
!37 = !DICompositeType(tag: DW_TAG_array_type, baseType: !38, size: 136, elements: !28)
!38 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !27)
!39 = !DIGlobalVariableExpression(var: !40, expr: !DIExpression())
!40 = distinct !DIGlobalVariable(scope: null, file: !25, line: 118, type: !41, isLocal: true, isDefinition: true)
!41 = !DICompositeType(tag: DW_TAG_array_type, baseType: !27, size: 176, elements: !42)
!42 = !{!43}
!43 = !DISubrange(count: 22)
!44 = !DIGlobalVariableExpression(var: !45, expr: !DIExpression())
!45 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !46, line: 17, type: !47, isLocal: false, isDefinition: true)
!46 = !DIFile(filename: "libvsync/test/spinlock/hemlock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "c89016400c50221a4dd9351a01fab5ae")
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
!57 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !25, line: 106, type: !58, isLocal: true, isDefinition: true)
!58 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !59)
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
!71 = distinct !DISubprogram(name: "init", scope: !25, file: !25, line: 73, type: !72, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!72 = !DISubroutineType(types: !73)
!73 = !{null}
!74 = !DILocation(line: 75, column: 1, scope: !71)
!75 = distinct !DISubprogram(name: "post", scope: !25, file: !25, line: 82, type: !72, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!76 = !DILocation(line: 84, column: 1, scope: !75)
!77 = distinct !DISubprogram(name: "fini", scope: !25, file: !25, line: 91, type: !72, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!78 = !DILocation(line: 93, column: 1, scope: !77)
!79 = distinct !DISubprogram(name: "cs", scope: !25, file: !25, line: 109, type: !72, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!80 = !DILocation(line: 111, column: 11, scope: !79)
!81 = !DILocation(line: 112, column: 11, scope: !79)
!82 = !DILocation(line: 113, column: 1, scope: !79)
!83 = distinct !DISubprogram(name: "check", scope: !25, file: !25, line: 115, type: !72, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!84 = !DILocation(line: 117, column: 5, scope: !85)
!85 = distinct !DILexicalBlock(scope: !86, file: !25, line: 117, column: 5)
!86 = distinct !DILexicalBlock(scope: !83, file: !25, line: 117, column: 5)
!87 = !DILocation(line: 117, column: 5, scope: !86)
!88 = !DILocation(line: 118, column: 5, scope: !89)
!89 = distinct !DILexicalBlock(scope: !90, file: !25, line: 118, column: 5)
!90 = distinct !DILexicalBlock(scope: !83, file: !25, line: 118, column: 5)
!91 = !DILocation(line: 118, column: 5, scope: !90)
!92 = !DILocation(line: 119, column: 1, scope: !83)
!93 = distinct !DISubprogram(name: "main", scope: !25, file: !25, line: 145, type: !94, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!94 = !DISubroutineType(types: !95)
!95 = !{!96}
!96 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!97 = !{}
!98 = !DILocalVariable(name: "t", scope: !93, file: !25, line: 147, type: !99)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !100, size: 96, elements: !54)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !101, line: 27, baseType: !102)
!101 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!102 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!103 = !DILocation(line: 147, column: 15, scope: !93)
!104 = !DILocation(line: 154, column: 5, scope: !93)
!105 = !DILocalVariable(name: "i", scope: !106, file: !25, line: 156, type: !6)
!106 = distinct !DILexicalBlock(scope: !93, file: !25, line: 156, column: 5)
!107 = !DILocation(line: 156, column: 21, scope: !106)
!108 = !DILocation(line: 156, column: 10, scope: !106)
!109 = !DILocation(line: 156, column: 28, scope: !110)
!110 = distinct !DILexicalBlock(scope: !106, file: !25, line: 156, column: 5)
!111 = !DILocation(line: 156, column: 30, scope: !110)
!112 = !DILocation(line: 156, column: 5, scope: !106)
!113 = !DILocation(line: 157, column: 33, scope: !114)
!114 = distinct !DILexicalBlock(scope: !110, file: !25, line: 156, column: 47)
!115 = !DILocation(line: 157, column: 31, scope: !114)
!116 = !DILocation(line: 157, column: 53, scope: !114)
!117 = !DILocation(line: 157, column: 45, scope: !114)
!118 = !DILocation(line: 157, column: 15, scope: !114)
!119 = !DILocation(line: 158, column: 5, scope: !114)
!120 = !DILocation(line: 156, column: 43, scope: !110)
!121 = !DILocation(line: 156, column: 5, scope: !110)
!122 = distinct !{!122, !112, !123, !124}
!123 = !DILocation(line: 158, column: 5, scope: !106)
!124 = !{!"llvm.loop.mustprogress"}
!125 = !DILocation(line: 160, column: 5, scope: !93)
!126 = !DILocalVariable(name: "i", scope: !127, file: !25, line: 162, type: !6)
!127 = distinct !DILexicalBlock(scope: !93, file: !25, line: 162, column: 5)
!128 = !DILocation(line: 162, column: 21, scope: !127)
!129 = !DILocation(line: 162, column: 10, scope: !127)
!130 = !DILocation(line: 162, column: 28, scope: !131)
!131 = distinct !DILexicalBlock(scope: !127, file: !25, line: 162, column: 5)
!132 = !DILocation(line: 162, column: 30, scope: !131)
!133 = !DILocation(line: 162, column: 5, scope: !127)
!134 = !DILocation(line: 163, column: 30, scope: !135)
!135 = distinct !DILexicalBlock(scope: !131, file: !25, line: 162, column: 47)
!136 = !DILocation(line: 163, column: 28, scope: !135)
!137 = !DILocation(line: 163, column: 15, scope: !135)
!138 = !DILocation(line: 164, column: 5, scope: !135)
!139 = !DILocation(line: 162, column: 43, scope: !131)
!140 = !DILocation(line: 162, column: 5, scope: !131)
!141 = distinct !{!141, !133, !142, !124}
!142 = !DILocation(line: 164, column: 5, scope: !127)
!143 = !DILocation(line: 171, column: 5, scope: !93)
!144 = !DILocation(line: 172, column: 5, scope: !93)
!145 = !DILocation(line: 174, column: 5, scope: !93)
!146 = distinct !DISubprogram(name: "run", scope: !25, file: !25, line: 123, type: !147, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!147 = !DISubroutineType(types: !148)
!148 = !{!5, !5}
!149 = !DILocalVariable(name: "arg", arg: 1, scope: !146, file: !25, line: 123, type: !5)
!150 = !DILocation(line: 123, column: 11, scope: !146)
!151 = !DILocalVariable(name: "tid", scope: !146, file: !25, line: 125, type: !58)
!152 = !DILocation(line: 125, column: 15, scope: !146)
!153 = !DILocation(line: 125, column: 33, scope: !146)
!154 = !DILocation(line: 125, column: 21, scope: !146)
!155 = !DILocalVariable(name: "i", scope: !156, file: !25, line: 129, type: !96)
!156 = distinct !DILexicalBlock(scope: !146, file: !25, line: 129, column: 5)
!157 = !DILocation(line: 129, column: 14, scope: !156)
!158 = !DILocation(line: 129, column: 10, scope: !156)
!159 = !DILocation(line: 129, column: 21, scope: !160)
!160 = distinct !DILexicalBlock(scope: !156, file: !25, line: 129, column: 5)
!161 = !DILocation(line: 129, column: 23, scope: !160)
!162 = !DILocation(line: 129, column: 28, scope: !160)
!163 = !DILocation(line: 129, column: 31, scope: !160)
!164 = !DILocation(line: 0, scope: !160)
!165 = !DILocation(line: 129, column: 5, scope: !156)
!166 = !DILocalVariable(name: "j", scope: !167, file: !25, line: 133, type: !96)
!167 = distinct !DILexicalBlock(scope: !168, file: !25, line: 133, column: 9)
!168 = distinct !DILexicalBlock(scope: !160, file: !25, line: 129, column: 63)
!169 = !DILocation(line: 133, column: 18, scope: !167)
!170 = !DILocation(line: 133, column: 14, scope: !167)
!171 = !DILocation(line: 133, column: 25, scope: !172)
!172 = distinct !DILexicalBlock(scope: !167, file: !25, line: 133, column: 9)
!173 = !DILocation(line: 133, column: 27, scope: !172)
!174 = !DILocation(line: 133, column: 32, scope: !172)
!175 = !DILocation(line: 133, column: 35, scope: !172)
!176 = !DILocation(line: 0, scope: !172)
!177 = !DILocation(line: 133, column: 9, scope: !167)
!178 = !DILocation(line: 134, column: 21, scope: !179)
!179 = distinct !DILexicalBlock(scope: !172, file: !25, line: 133, column: 67)
!180 = !DILocation(line: 134, column: 13, scope: !179)
!181 = !DILocation(line: 135, column: 13, scope: !179)
!182 = !DILocation(line: 136, column: 9, scope: !179)
!183 = !DILocation(line: 133, column: 63, scope: !172)
!184 = !DILocation(line: 133, column: 9, scope: !172)
!185 = distinct !{!185, !177, !186, !124}
!186 = !DILocation(line: 136, column: 9, scope: !167)
!187 = !DILocalVariable(name: "j", scope: !188, file: !25, line: 137, type: !96)
!188 = distinct !DILexicalBlock(scope: !168, file: !25, line: 137, column: 9)
!189 = !DILocation(line: 137, column: 18, scope: !188)
!190 = !DILocation(line: 137, column: 14, scope: !188)
!191 = !DILocation(line: 137, column: 25, scope: !192)
!192 = distinct !DILexicalBlock(scope: !188, file: !25, line: 137, column: 9)
!193 = !DILocation(line: 137, column: 27, scope: !192)
!194 = !DILocation(line: 137, column: 32, scope: !192)
!195 = !DILocation(line: 137, column: 35, scope: !192)
!196 = !DILocation(line: 0, scope: !192)
!197 = !DILocation(line: 137, column: 9, scope: !188)
!198 = !DILocation(line: 138, column: 21, scope: !199)
!199 = distinct !DILexicalBlock(scope: !192, file: !25, line: 137, column: 67)
!200 = !DILocation(line: 138, column: 13, scope: !199)
!201 = !DILocation(line: 139, column: 9, scope: !199)
!202 = !DILocation(line: 137, column: 63, scope: !192)
!203 = !DILocation(line: 137, column: 9, scope: !192)
!204 = distinct !{!204, !197, !205, !124}
!205 = !DILocation(line: 139, column: 9, scope: !188)
!206 = !DILocation(line: 140, column: 5, scope: !168)
!207 = !DILocation(line: 129, column: 59, scope: !160)
!208 = !DILocation(line: 129, column: 5, scope: !160)
!209 = distinct !{!209, !165, !210, !124}
!210 = !DILocation(line: 140, column: 5, scope: !156)
!211 = !DILocation(line: 141, column: 5, scope: !146)
!212 = distinct !DISubprogram(name: "acquire", scope: !46, file: !46, line: 21, type: !213, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!213 = !DISubroutineType(types: !214)
!214 = !{null, !58}
!215 = !DILocalVariable(name: "tid", arg: 1, scope: !212, file: !46, line: 21, type: !58)
!216 = !DILocation(line: 21, column: 19, scope: !212)
!217 = !DILocation(line: 23, column: 9, scope: !218)
!218 = distinct !DILexicalBlock(scope: !212, file: !46, line: 23, column: 9)
!219 = !DILocation(line: 23, column: 13, scope: !218)
!220 = !DILocation(line: 23, column: 9, scope: !212)
!221 = !DILocalVariable(name: "acquired", scope: !222, file: !46, line: 25, type: !223)
!222 = distinct !DILexicalBlock(scope: !218, file: !46, line: 23, column: 30)
!223 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !7, line: 52, baseType: !224)
!224 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!225 = !DILocation(line: 25, column: 17, scope: !222)
!226 = !DILocation(line: 25, column: 61, scope: !222)
!227 = !DILocation(line: 25, column: 55, scope: !222)
!228 = !DILocation(line: 25, column: 28, scope: !222)
!229 = !DILocation(line: 26, column: 29, scope: !222)
!230 = !DILocation(line: 26, column: 9, scope: !222)
!231 = !DILocation(line: 30, column: 5, scope: !222)
!232 = !DILocation(line: 31, column: 39, scope: !233)
!233 = distinct !DILexicalBlock(scope: !218, file: !46, line: 30, column: 12)
!234 = !DILocation(line: 31, column: 33, scope: !233)
!235 = !DILocation(line: 31, column: 9, scope: !233)
!236 = !DILocation(line: 33, column: 1, scope: !212)
!237 = distinct !DISubprogram(name: "hemlock_tryacquire", scope: !13, file: !13, line: 59, type: !238, scopeLine: 60, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!238 = !DISubroutineType(types: !239)
!239 = !{!96, !240, !11}
!240 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !47, size: 32)
!241 = !DILocalVariable(name: "l", arg: 1, scope: !237, file: !13, line: 59, type: !240)
!242 = !DILocation(line: 59, column: 31, scope: !237)
!243 = !DILocalVariable(name: "node", arg: 2, scope: !237, file: !13, line: 59, type: !11)
!244 = !DILocation(line: 59, column: 46, scope: !237)
!245 = !DILocalVariable(name: "pred", scope: !237, file: !13, line: 61, type: !11)
!246 = !DILocation(line: 61, column: 17, scope: !237)
!247 = !DILocation(line: 63, column: 27, scope: !237)
!248 = !DILocation(line: 63, column: 33, scope: !237)
!249 = !DILocation(line: 63, column: 5, scope: !237)
!250 = !DILocation(line: 64, column: 50, scope: !237)
!251 = !DILocation(line: 64, column: 53, scope: !237)
!252 = !DILocation(line: 64, column: 65, scope: !237)
!253 = !DILocation(line: 64, column: 26, scope: !237)
!254 = !DILocation(line: 64, column: 10, scope: !237)
!255 = !DILocation(line: 65, column: 12, scope: !237)
!256 = !DILocation(line: 65, column: 17, scope: !237)
!257 = !DILocation(line: 65, column: 5, scope: !237)
!258 = distinct !DISubprogram(name: "verification_assume", scope: !259, file: !259, line: 113, type: !260, scopeLine: 114, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!259 = !DIFile(filename: "libvsync/vatomic/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8acc7bed9ebbe74ee03a85269867f499")
!260 = !DISubroutineType(types: !261)
!261 = !{null, !223}
!262 = !DILocalVariable(name: "cond", arg: 1, scope: !258, file: !259, line: 113, type: !223)
!263 = !DILocation(line: 113, column: 29, scope: !258)
!264 = !DILocation(line: 115, column: 23, scope: !258)
!265 = !DILocation(line: 115, column: 5, scope: !258)
!266 = !DILocation(line: 116, column: 1, scope: !258)
!267 = distinct !DISubprogram(name: "hemlock_acquire", scope: !13, file: !13, line: 75, type: !268, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!268 = !DISubroutineType(types: !269)
!269 = !{null, !240, !11}
!270 = !DILocalVariable(name: "l", arg: 1, scope: !267, file: !13, line: 75, type: !240)
!271 = !DILocation(line: 75, column: 28, scope: !267)
!272 = !DILocalVariable(name: "node", arg: 2, scope: !267, file: !13, line: 75, type: !11)
!273 = !DILocation(line: 75, column: 43, scope: !267)
!274 = !DILocalVariable(name: "pred", scope: !267, file: !13, line: 77, type: !11)
!275 = !DILocation(line: 77, column: 17, scope: !267)
!276 = !DILocation(line: 79, column: 27, scope: !267)
!277 = !DILocation(line: 79, column: 33, scope: !267)
!278 = !DILocation(line: 79, column: 5, scope: !267)
!279 = !DILocation(line: 80, column: 43, scope: !267)
!280 = !DILocation(line: 80, column: 46, scope: !267)
!281 = !DILocation(line: 80, column: 52, scope: !267)
!282 = !DILocation(line: 80, column: 26, scope: !267)
!283 = !DILocation(line: 80, column: 10, scope: !267)
!284 = !DILocation(line: 81, column: 9, scope: !285)
!285 = distinct !DILexicalBlock(scope: !267, file: !13, line: 81, column: 9)
!286 = !DILocation(line: 81, column: 14, scope: !285)
!287 = !DILocation(line: 81, column: 9, scope: !267)
!288 = !DILocation(line: 82, column: 9, scope: !289)
!289 = distinct !DILexicalBlock(scope: !285, file: !13, line: 81, column: 23)
!290 = !DILocation(line: 86, column: 30, scope: !267)
!291 = !DILocation(line: 86, column: 36, scope: !267)
!292 = !DILocation(line: 86, column: 43, scope: !267)
!293 = !DILocation(line: 86, column: 5, scope: !267)
!294 = !DILocation(line: 87, column: 27, scope: !267)
!295 = !DILocation(line: 87, column: 33, scope: !267)
!296 = !DILocation(line: 87, column: 5, scope: !267)
!297 = !DILocation(line: 92, column: 1, scope: !267)
!298 = distinct !DISubprogram(name: "release", scope: !46, file: !46, line: 36, type: !213, scopeLine: 37, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!299 = !DILocalVariable(name: "tid", arg: 1, scope: !298, file: !46, line: 36, type: !58)
!300 = !DILocation(line: 36, column: 19, scope: !298)
!301 = !DILocation(line: 38, column: 35, scope: !298)
!302 = !DILocation(line: 38, column: 29, scope: !298)
!303 = !DILocation(line: 38, column: 5, scope: !298)
!304 = !DILocation(line: 39, column: 1, scope: !298)
!305 = distinct !DISubprogram(name: "hemlock_release", scope: !13, file: !13, line: 101, type: !268, scopeLine: 102, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!306 = !DILocalVariable(name: "l", arg: 1, scope: !305, file: !13, line: 101, type: !240)
!307 = !DILocation(line: 101, column: 28, scope: !305)
!308 = !DILocalVariable(name: "node", arg: 2, scope: !305, file: !13, line: 101, type: !11)
!309 = !DILocation(line: 101, column: 43, scope: !305)
!310 = !DILocation(line: 103, column: 30, scope: !311)
!311 = distinct !DILexicalBlock(scope: !305, file: !13, line: 103, column: 9)
!312 = !DILocation(line: 103, column: 33, scope: !311)
!313 = !DILocation(line: 103, column: 9, scope: !311)
!314 = !DILocation(line: 103, column: 42, scope: !311)
!315 = !DILocation(line: 103, column: 39, scope: !311)
!316 = !DILocation(line: 103, column: 47, scope: !311)
!317 = !DILocation(line: 104, column: 33, scope: !311)
!318 = !DILocation(line: 104, column: 36, scope: !311)
!319 = !DILocation(line: 104, column: 42, scope: !311)
!320 = !DILocation(line: 104, column: 9, scope: !311)
!321 = !DILocation(line: 104, column: 57, scope: !311)
!322 = !DILocation(line: 104, column: 54, scope: !311)
!323 = !DILocation(line: 103, column: 9, scope: !305)
!324 = !DILocation(line: 105, column: 9, scope: !325)
!325 = distinct !DILexicalBlock(scope: !311, file: !13, line: 104, column: 63)
!326 = !DILocation(line: 107, column: 27, scope: !305)
!327 = !DILocation(line: 107, column: 33, scope: !305)
!328 = !DILocation(line: 107, column: 40, scope: !305)
!329 = !DILocation(line: 107, column: 5, scope: !305)
!330 = !DILocation(line: 110, column: 30, scope: !305)
!331 = !DILocation(line: 110, column: 36, scope: !305)
!332 = !DILocation(line: 110, column: 5, scope: !305)
!333 = !DILocation(line: 120, column: 1, scope: !305)
!334 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !335, file: !335, line: 558, type: !336, scopeLine: 559, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!335 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!336 = !DISubroutineType(types: !337)
!337 = !{null, !338, !5}
!338 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!339 = !DILocalVariable(name: "a", arg: 1, scope: !334, file: !335, line: 558, type: !338)
!340 = !DILocation(line: 558, column: 36, scope: !334)
!341 = !DILocalVariable(name: "v", arg: 2, scope: !334, file: !335, line: 558, type: !5)
!342 = !DILocation(line: 558, column: 45, scope: !334)
!343 = !DILocation(line: 560, column: 5, scope: !334)
!344 = !{i64 2147948363}
!345 = !DILocation(line: 561, column: 23, scope: !334)
!346 = !DILocation(line: 561, column: 26, scope: !334)
!347 = !DILocation(line: 561, column: 30, scope: !334)
!348 = !DILocation(line: 561, column: 5, scope: !334)
!349 = !DILocation(line: 562, column: 5, scope: !334)
!350 = !{i64 2147948403}
!351 = !DILocation(line: 563, column: 1, scope: !334)
!352 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_acq", scope: !335, file: !335, line: 1275, type: !353, scopeLine: 1276, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!353 = !DISubroutineType(types: !354)
!354 = !{!5, !338, !5, !5}
!355 = !DILocalVariable(name: "a", arg: 1, scope: !352, file: !335, line: 1275, type: !338)
!356 = !DILocation(line: 1275, column: 38, scope: !352)
!357 = !DILocalVariable(name: "e", arg: 2, scope: !352, file: !335, line: 1275, type: !5)
!358 = !DILocation(line: 1275, column: 47, scope: !352)
!359 = !DILocalVariable(name: "v", arg: 3, scope: !352, file: !335, line: 1275, type: !5)
!360 = !DILocation(line: 1275, column: 56, scope: !352)
!361 = !DILocalVariable(name: "exp", scope: !352, file: !335, line: 1277, type: !5)
!362 = !DILocation(line: 1277, column: 11, scope: !352)
!363 = !DILocation(line: 1277, column: 25, scope: !352)
!364 = !DILocation(line: 1278, column: 5, scope: !352)
!365 = !{i64 2147951993}
!366 = !DILocation(line: 1279, column: 34, scope: !352)
!367 = !DILocation(line: 1279, column: 37, scope: !352)
!368 = !DILocation(line: 1279, column: 55, scope: !352)
!369 = !DILocation(line: 1279, column: 5, scope: !352)
!370 = !DILocation(line: 1281, column: 5, scope: !352)
!371 = !{i64 2147952035}
!372 = !DILocation(line: 1282, column: 12, scope: !352)
!373 = !DILocation(line: 1282, column: 5, scope: !352)
!374 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !335, file: !335, line: 875, type: !375, scopeLine: 876, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!375 = !DISubroutineType(types: !376)
!376 = !{!5, !338, !5}
!377 = !DILocalVariable(name: "a", arg: 1, scope: !374, file: !335, line: 875, type: !338)
!378 = !DILocation(line: 875, column: 31, scope: !374)
!379 = !DILocalVariable(name: "v", arg: 2, scope: !374, file: !335, line: 875, type: !5)
!380 = !DILocation(line: 875, column: 40, scope: !374)
!381 = !DILocation(line: 877, column: 5, scope: !374)
!382 = !{i64 2147950001}
!383 = !DILocalVariable(name: "tmp", scope: !374, file: !335, line: 878, type: !5)
!384 = !DILocation(line: 878, column: 11, scope: !374)
!385 = !DILocation(line: 879, column: 38, scope: !374)
!386 = !DILocation(line: 879, column: 41, scope: !374)
!387 = !DILocation(line: 879, column: 53, scope: !374)
!388 = !DILocation(line: 879, column: 17, scope: !374)
!389 = !DILocation(line: 880, column: 5, scope: !374)
!390 = !{i64 2147950041}
!391 = !DILocation(line: 881, column: 12, scope: !374)
!392 = !DILocation(line: 881, column: 5, scope: !374)
!393 = distinct !DISubprogram(name: "vatomicptr_await_eq_acq", scope: !394, file: !394, line: 4492, type: !395, scopeLine: 4493, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!394 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!395 = !DISubroutineType(types: !396)
!396 = !{!5, !397, !5}
!397 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !398, size: 32)
!398 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!399 = !DILocalVariable(name: "a", arg: 1, scope: !393, file: !394, line: 4492, type: !397)
!400 = !DILocation(line: 4492, column: 45, scope: !393)
!401 = !DILocalVariable(name: "c", arg: 2, scope: !393, file: !394, line: 4492, type: !5)
!402 = !DILocation(line: 4492, column: 54, scope: !393)
!403 = !DILocalVariable(name: "ret", scope: !393, file: !394, line: 4494, type: !5)
!404 = !DILocation(line: 4494, column: 11, scope: !393)
!405 = !DILocation(line: 4494, column: 17, scope: !393)
!406 = !DILocalVariable(name: "o", scope: !393, file: !394, line: 4495, type: !5)
!407 = !DILocation(line: 4495, column: 11, scope: !393)
!408 = !DILocalVariable(name: "tmp", scope: !409, file: !394, line: 4496, type: !96)
!409 = distinct !DILexicalBlock(scope: !393, file: !394, line: 4496, column: 5)
!410 = !DILocation(line: 4496, column: 5, scope: !409)
!411 = !DILocation(line: 4496, column: 5, scope: !412)
!412 = distinct !DILexicalBlock(scope: !409, file: !394, line: 4496, column: 5)
!413 = !DILocation(line: 4497, column: 9, scope: !414)
!414 = distinct !DILexicalBlock(scope: !412, file: !394, line: 4496, column: 53)
!415 = !DILocation(line: 4497, column: 9, scope: !416)
!416 = distinct !DILexicalBlock(scope: !414, file: !394, line: 4497, column: 9)
!417 = !DILocation(line: 4498, column: 15, scope: !414)
!418 = !DILocation(line: 4498, column: 13, scope: !414)
!419 = distinct !{!419, !410, !420, !124}
!420 = !DILocation(line: 4499, column: 5, scope: !409)
!421 = !DILocation(line: 4500, column: 12, scope: !393)
!422 = !DILocation(line: 4500, column: 5, scope: !393)
!423 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !335, file: !335, line: 305, type: !424, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!424 = !DISubroutineType(types: !425)
!425 = !{!5, !397}
!426 = !DILocalVariable(name: "a", arg: 1, scope: !423, file: !335, line: 305, type: !397)
!427 = !DILocation(line: 305, column: 41, scope: !423)
!428 = !DILocation(line: 307, column: 5, scope: !423)
!429 = !{i64 2147946881}
!430 = !DILocalVariable(name: "tmp", scope: !423, file: !335, line: 308, type: !5)
!431 = !DILocation(line: 308, column: 11, scope: !423)
!432 = !DILocation(line: 308, column: 42, scope: !423)
!433 = !DILocation(line: 308, column: 45, scope: !423)
!434 = !DILocation(line: 308, column: 25, scope: !423)
!435 = !DILocation(line: 309, column: 5, scope: !423)
!436 = !{i64 2147946921}
!437 = !DILocation(line: 310, column: 12, scope: !423)
!438 = !DILocation(line: 310, column: 5, scope: !423)
!439 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !335, file: !335, line: 319, type: !424, scopeLine: 320, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!440 = !DILocalVariable(name: "a", arg: 1, scope: !439, file: !335, line: 319, type: !397)
!441 = !DILocation(line: 319, column: 41, scope: !439)
!442 = !DILocation(line: 321, column: 5, scope: !439)
!443 = !{i64 2147946959}
!444 = !DILocalVariable(name: "tmp", scope: !439, file: !335, line: 322, type: !5)
!445 = !DILocation(line: 322, column: 11, scope: !439)
!446 = !DILocation(line: 322, column: 42, scope: !439)
!447 = !DILocation(line: 322, column: 45, scope: !439)
!448 = !DILocation(line: 322, column: 25, scope: !439)
!449 = !DILocation(line: 323, column: 5, scope: !439)
!450 = !{i64 2147946999}
!451 = !DILocation(line: 324, column: 12, scope: !439)
!452 = !DILocation(line: 324, column: 5, scope: !439)
!453 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !335, file: !335, line: 1291, type: !353, scopeLine: 1292, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!454 = !DILocalVariable(name: "a", arg: 1, scope: !453, file: !335, line: 1291, type: !338)
!455 = !DILocation(line: 1291, column: 38, scope: !453)
!456 = !DILocalVariable(name: "e", arg: 2, scope: !453, file: !335, line: 1291, type: !5)
!457 = !DILocation(line: 1291, column: 47, scope: !453)
!458 = !DILocalVariable(name: "v", arg: 3, scope: !453, file: !335, line: 1291, type: !5)
!459 = !DILocation(line: 1291, column: 56, scope: !453)
!460 = !DILocalVariable(name: "exp", scope: !453, file: !335, line: 1293, type: !5)
!461 = !DILocation(line: 1293, column: 11, scope: !453)
!462 = !DILocation(line: 1293, column: 25, scope: !453)
!463 = !DILocation(line: 1294, column: 5, scope: !453)
!464 = !{i64 2147952073}
!465 = !DILocation(line: 1295, column: 34, scope: !453)
!466 = !DILocation(line: 1295, column: 37, scope: !453)
!467 = !DILocation(line: 1295, column: 55, scope: !453)
!468 = !DILocation(line: 1295, column: 5, scope: !453)
!469 = !DILocation(line: 1297, column: 5, scope: !453)
!470 = !{i64 2147952115}
!471 = !DILocation(line: 1298, column: 12, scope: !453)
!472 = !DILocation(line: 1298, column: 5, scope: !453)
!473 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !335, file: !335, line: 545, type: !336, scopeLine: 546, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!474 = !DILocalVariable(name: "a", arg: 1, scope: !473, file: !335, line: 545, type: !338)
!475 = !DILocation(line: 545, column: 36, scope: !473)
!476 = !DILocalVariable(name: "v", arg: 2, scope: !473, file: !335, line: 545, type: !5)
!477 = !DILocation(line: 545, column: 45, scope: !473)
!478 = !DILocation(line: 547, column: 5, scope: !473)
!479 = !{i64 2147948285}
!480 = !DILocation(line: 548, column: 23, scope: !473)
!481 = !DILocation(line: 548, column: 26, scope: !473)
!482 = !DILocation(line: 548, column: 30, scope: !473)
!483 = !DILocation(line: 548, column: 5, scope: !473)
!484 = !DILocation(line: 549, column: 5, scope: !473)
!485 = !{i64 2147948325}
!486 = !DILocation(line: 550, column: 1, scope: !473)
!487 = distinct !DISubprogram(name: "vatomicptr_await_eq_rlx", scope: !394, file: !394, line: 4509, type: !395, scopeLine: 4510, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!488 = !DILocalVariable(name: "a", arg: 1, scope: !487, file: !394, line: 4509, type: !397)
!489 = !DILocation(line: 4509, column: 45, scope: !487)
!490 = !DILocalVariable(name: "c", arg: 2, scope: !487, file: !394, line: 4509, type: !5)
!491 = !DILocation(line: 4509, column: 54, scope: !487)
!492 = !DILocalVariable(name: "ret", scope: !487, file: !394, line: 4511, type: !5)
!493 = !DILocation(line: 4511, column: 11, scope: !487)
!494 = !DILocation(line: 4511, column: 17, scope: !487)
!495 = !DILocalVariable(name: "o", scope: !487, file: !394, line: 4512, type: !5)
!496 = !DILocation(line: 4512, column: 11, scope: !487)
!497 = !DILocalVariable(name: "tmp", scope: !498, file: !394, line: 4513, type: !96)
!498 = distinct !DILexicalBlock(scope: !487, file: !394, line: 4513, column: 5)
!499 = !DILocation(line: 4513, column: 5, scope: !498)
!500 = !DILocation(line: 4513, column: 5, scope: !501)
!501 = distinct !DILexicalBlock(scope: !498, file: !394, line: 4513, column: 5)
!502 = !DILocation(line: 4514, column: 9, scope: !503)
!503 = distinct !DILexicalBlock(scope: !501, file: !394, line: 4513, column: 53)
!504 = !DILocation(line: 4514, column: 9, scope: !505)
!505 = distinct !DILexicalBlock(scope: !503, file: !394, line: 4514, column: 9)
!506 = !DILocation(line: 4515, column: 15, scope: !503)
!507 = !DILocation(line: 4515, column: 13, scope: !503)
!508 = distinct !{!508, !499, !509, !124}
!509 = !DILocation(line: 4516, column: 5, scope: !498)
!510 = !DILocation(line: 4517, column: 12, scope: !487)
!511 = !DILocation(line: 4517, column: 5, scope: !487)
