; ModuleID = '/opt/libvsync/test/spinlock/rec_mcslock.c'
source_filename = "/opt/libvsync/test/spinlock/rec_mcslock.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.rec_mcslock_s = type { %struct.mcslock_s, %struct.vatomic32_s, i32, [120 x i8] }
%struct.mcslock_s = type { %struct.vatomicptr_s, [124 x i8] }
%struct.vatomicptr_s = type { ptr }
%struct.vatomic32_s = type { i32 }
%struct.mcs_node_s = type { %struct.vatomicptr_s, %struct.vatomic32_s, [120 x i8] }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !73
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !33
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !40
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !45
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 1)\00", align 1, !dbg !49
@lock = dso_local global %struct.rec_mcslock_s { %struct.mcslock_s { %struct.vatomicptr_s zeroinitializer, [124 x i8] undef }, %struct.vatomic32_s { i32 -1 }, i32 0, [120 x i8] undef }, align 128, !dbg !54
@nodes = dso_local global [3 x %struct.mcs_node_s] zeroinitializer, align 128, !dbg !68
@.str.3 = private unnamed_addr constant [23 x i8] c"this value is reserved\00", align 1, !dbg !75
@.str.4 = private unnamed_addr constant [48 x i8] c"id != (4294967295U) && \22this value is reserved\22\00", align 1, !dbg !80
@.str.5 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/include/vsync/spinlock/rec_mcslock.h\00", align 1, !dbg !85
@__PRETTY_FUNCTION__.rec_mcslock_acquire = private unnamed_addr constant [67 x i8] c"void rec_mcslock_acquire(rec_mcslock_t *, vuint32_t, mcs_node_t *)\00", align 1, !dbg !87

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !100 {
  ret void, !dbg !103
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !104 {
  ret void, !dbg !105
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !106 {
  ret void, !dbg !107
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !108 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !109
  %2 = add i32 %1, 1, !dbg !109
  store i32 %2, ptr @g_cs_x, align 4, !dbg !109
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !110
  %4 = add i32 %3, 1, !dbg !110
  store i32 %4, ptr @g_cs_y, align 4, !dbg !110
  ret void, !dbg !111
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !112 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !113
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !113
  %3 = icmp eq i32 %1, %2, !dbg !113
  br i1 %3, label %4, label %5, !dbg !116

4:                                                ; preds = %0
  br label %6, !dbg !116

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !113
  unreachable, !dbg !113

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !117
  %8 = icmp eq i32 %7, 4, !dbg !117
  br i1 %8, label %9, label %10, !dbg !120

9:                                                ; preds = %6
  br label %11, !dbg !120

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #4, !dbg !117
  unreachable, !dbg !117

11:                                               ; preds = %9
  ret void, !dbg !121
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !122 {
  %1 = alloca i32, align 4
  %2 = alloca [3 x i32], align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !127, !DIExpression(), !132)
  call void @init(), !dbg !133
    #dbg_declare(ptr %3, !134, !DIExpression(), !136)
  store i32 0, ptr %3, align 4, !dbg !136
  br label %5, !dbg !137

5:                                                ; preds = %14, %0
  %6 = load i32, ptr %3, align 4, !dbg !138
  %7 = icmp ult i32 %6, 3, !dbg !140
  br i1 %7, label %8, label %17, !dbg !141

8:                                                ; preds = %5
  %9 = load i32, ptr %3, align 4, !dbg !142
  %10 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %9, !dbg !144
  %11 = load i32, ptr %3, align 4, !dbg !145
  %12 = inttoptr i32 %11 to ptr, !dbg !146
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #5, !dbg !147
  br label %14, !dbg !148

14:                                               ; preds = %8
  %15 = load i32, ptr %3, align 4, !dbg !149
  %16 = add i32 %15, 1, !dbg !149
  store i32 %16, ptr %3, align 4, !dbg !149
  br label %5, !dbg !150, !llvm.loop !151

17:                                               ; preds = %5
  call void @post(), !dbg !154
    #dbg_declare(ptr %4, !155, !DIExpression(), !157)
  store i32 0, ptr %4, align 4, !dbg !157
  br label %18, !dbg !158

18:                                               ; preds = %26, %17
  %19 = load i32, ptr %4, align 4, !dbg !159
  %20 = icmp ult i32 %19, 3, !dbg !161
  br i1 %20, label %21, label %29, !dbg !162

21:                                               ; preds = %18
  %22 = load i32, ptr %4, align 4, !dbg !163
  %23 = getelementptr inbounds [3 x i32], ptr %2, i32 0, i32 %22, !dbg !165
  %24 = load i32, ptr %23, align 4, !dbg !165
  %25 = call i32 @pthread_join(i32 noundef %24, ptr noundef null), !dbg !166
  br label %26, !dbg !167

26:                                               ; preds = %21
  %27 = load i32, ptr %4, align 4, !dbg !168
  %28 = add i32 %27, 1, !dbg !168
  store i32 %28, ptr %4, align 4, !dbg !168
  br label %18, !dbg !169, !llvm.loop !170

29:                                               ; preds = %18
  call void @check(), !dbg !172
  call void @fini(), !dbg !173
  ret i32 0, !dbg !174
}

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #2

; Function Attrs: noinline nounwind optnone
define internal ptr @run(ptr noundef %0) #0 !dbg !175 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !178, !DIExpression(), !179)
    #dbg_declare(ptr %3, !180, !DIExpression(), !181)
  %7 = load ptr, ptr %2, align 4, !dbg !182
  %8 = ptrtoint ptr %7 to i32, !dbg !183
  store i32 %8, ptr %3, align 4, !dbg !181
    #dbg_declare(ptr %4, !184, !DIExpression(), !186)
  store i32 0, ptr %4, align 4, !dbg !186
  br label %9, !dbg !187

9:                                                ; preds = %64, %1
  %10 = load i32, ptr %4, align 4, !dbg !188
  %11 = icmp eq i32 %10, 0, !dbg !190
  br i1 %11, label %21, label %12, !dbg !191

12:                                               ; preds = %9
  %13 = load i32, ptr %4, align 4, !dbg !192
  %14 = icmp eq i32 %13, 1, !dbg !192
  br i1 %14, label %15, label %19, !dbg !192

15:                                               ; preds = %12
  %16 = load i32, ptr %3, align 4, !dbg !192
  %17 = add i32 %16, 1, !dbg !192
  %18 = icmp ult i32 %17, 1, !dbg !192
  br label %19

19:                                               ; preds = %15, %12
  %20 = phi i1 [ false, %12 ], [ %18, %15 ], !dbg !193
  br label %21, !dbg !191

21:                                               ; preds = %19, %9
  %22 = phi i1 [ true, %9 ], [ %20, %19 ]
  br i1 %22, label %23, label %67, !dbg !194

23:                                               ; preds = %21
    #dbg_declare(ptr %5, !195, !DIExpression(), !198)
  store i32 0, ptr %5, align 4, !dbg !198
  br label %24, !dbg !199

24:                                               ; preds = %40, %23
  %25 = load i32, ptr %5, align 4, !dbg !200
  %26 = icmp eq i32 %25, 0, !dbg !202
  br i1 %26, label %36, label %27, !dbg !203

27:                                               ; preds = %24
  %28 = load i32, ptr %5, align 4, !dbg !204
  %29 = icmp eq i32 %28, 1, !dbg !204
  br i1 %29, label %30, label %34, !dbg !204

30:                                               ; preds = %27
  %31 = load i32, ptr %3, align 4, !dbg !204
  %32 = add i32 %31, 1, !dbg !204
  %33 = icmp ult i32 %32, 2, !dbg !204
  br label %34

34:                                               ; preds = %30, %27
  %35 = phi i1 [ false, %27 ], [ %33, %30 ], !dbg !205
  br label %36, !dbg !203

36:                                               ; preds = %34, %24
  %37 = phi i1 [ true, %24 ], [ %35, %34 ]
  br i1 %37, label %38, label %43, !dbg !206

38:                                               ; preds = %36
  %39 = load i32, ptr %3, align 4, !dbg !207
  call void @acquire(i32 noundef %39), !dbg !209
  call void @cs(), !dbg !210
  br label %40, !dbg !211

40:                                               ; preds = %38
  %41 = load i32, ptr %5, align 4, !dbg !212
  %42 = add nsw i32 %41, 1, !dbg !212
  store i32 %42, ptr %5, align 4, !dbg !212
  br label %24, !dbg !213, !llvm.loop !214

43:                                               ; preds = %36
    #dbg_declare(ptr %6, !216, !DIExpression(), !218)
  store i32 0, ptr %6, align 4, !dbg !218
  br label %44, !dbg !219

44:                                               ; preds = %60, %43
  %45 = load i32, ptr %6, align 4, !dbg !220
  %46 = icmp eq i32 %45, 0, !dbg !222
  br i1 %46, label %56, label %47, !dbg !223

47:                                               ; preds = %44
  %48 = load i32, ptr %6, align 4, !dbg !224
  %49 = icmp eq i32 %48, 1, !dbg !224
  br i1 %49, label %50, label %54, !dbg !224

50:                                               ; preds = %47
  %51 = load i32, ptr %3, align 4, !dbg !224
  %52 = add i32 %51, 1, !dbg !224
  %53 = icmp ult i32 %52, 2, !dbg !224
  br label %54

54:                                               ; preds = %50, %47
  %55 = phi i1 [ false, %47 ], [ %53, %50 ], !dbg !225
  br label %56, !dbg !223

56:                                               ; preds = %54, %44
  %57 = phi i1 [ true, %44 ], [ %55, %54 ]
  br i1 %57, label %58, label %63, !dbg !226

58:                                               ; preds = %56
  %59 = load i32, ptr %3, align 4, !dbg !227
  call void @release(i32 noundef %59), !dbg !229
  br label %60, !dbg !230

60:                                               ; preds = %58
  %61 = load i32, ptr %6, align 4, !dbg !231
  %62 = add nsw i32 %61, 1, !dbg !231
  store i32 %62, ptr %6, align 4, !dbg !231
  br label %44, !dbg !232, !llvm.loop !233

63:                                               ; preds = %56
  br label %64, !dbg !235

64:                                               ; preds = %63
  %65 = load i32, ptr %4, align 4, !dbg !236
  %66 = add nsw i32 %65, 1, !dbg !236
  store i32 %66, ptr %4, align 4, !dbg !236
  br label %9, !dbg !237, !llvm.loop !238

67:                                               ; preds = %21
  ret ptr null, !dbg !240
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define dso_local void @acquire(i32 noundef %0) #0 !dbg !241 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !244, !DIExpression(), !245)
  %3 = load i32, ptr %2, align 4, !dbg !246
  %4 = load i32, ptr %2, align 4, !dbg !247
  %5 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %4, !dbg !248
  call void @rec_mcslock_acquire(ptr noundef @lock, i32 noundef %3, ptr noundef %5), !dbg !249
  ret void, !dbg !250
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_mcslock_acquire(ptr noundef %0, i32 noundef %1, ptr noundef %2) #0 !dbg !251 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca ptr, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !255, !DIExpression(), !256)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !257, !DIExpression(), !256)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !258, !DIExpression(), !256)
  %7 = load i32, ptr %5, align 4, !dbg !259
  %8 = icmp ne i32 %7, -1, !dbg !259
  br i1 %8, label %9, label %11, !dbg !259

9:                                                ; preds = %3
  br i1 true, label %10, label %11, !dbg !262

10:                                               ; preds = %9
  br label %12, !dbg !262

11:                                               ; preds = %9, %3
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.5, i32 noundef 78, ptr noundef @__PRETTY_FUNCTION__.rec_mcslock_acquire) #4, !dbg !259
  unreachable, !dbg !259

12:                                               ; preds = %10
  %13 = load ptr, ptr %4, align 4, !dbg !263
  %14 = getelementptr inbounds %struct.rec_mcslock_s, ptr %13, i32 0, i32 1, !dbg !263
  %15 = call i32 @vatomic32_read_rlx(ptr noundef %14), !dbg !263
  %16 = load i32, ptr %5, align 4, !dbg !263
  %17 = icmp eq i32 %15, %16, !dbg !263
  br i1 %17, label %18, label %23, !dbg !256

18:                                               ; preds = %12
  %19 = load ptr, ptr %4, align 4, !dbg !265
  %20 = getelementptr inbounds %struct.rec_mcslock_s, ptr %19, i32 0, i32 2, !dbg !265
  %21 = load i32, ptr %20, align 4, !dbg !265
  %22 = add i32 %21, 1, !dbg !265
  store i32 %22, ptr %20, align 4, !dbg !265
  br label %30, !dbg !265

23:                                               ; preds = %12
  %24 = load ptr, ptr %4, align 4, !dbg !256
  %25 = getelementptr inbounds %struct.rec_mcslock_s, ptr %24, i32 0, i32 0, !dbg !256
  %26 = load ptr, ptr %6, align 4, !dbg !256
  call void @mcslock_acquire(ptr noundef %25, ptr noundef %26), !dbg !256
  %27 = load ptr, ptr %4, align 4, !dbg !256
  %28 = getelementptr inbounds %struct.rec_mcslock_s, ptr %27, i32 0, i32 1, !dbg !256
  %29 = load i32, ptr %5, align 4, !dbg !256
  call void @vatomic32_write_rlx(ptr noundef %28, i32 noundef %29), !dbg !256
  br label %30, !dbg !256

30:                                               ; preds = %23, %18
  ret void, !dbg !256
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !267 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !268, !DIExpression(), !269)
  %3 = load i32, ptr %2, align 4, !dbg !270
  %4 = getelementptr inbounds [3 x %struct.mcs_node_s], ptr @nodes, i32 0, i32 %3, !dbg !271
  call void @rec_mcslock_release(ptr noundef @lock, ptr noundef %4), !dbg !272
  ret void, !dbg !273
}

; Function Attrs: noinline nounwind optnone
define internal void @rec_mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !274 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !277, !DIExpression(), !278)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !279, !DIExpression(), !278)
  %5 = load ptr, ptr %3, align 4, !dbg !280
  %6 = getelementptr inbounds %struct.rec_mcslock_s, ptr %5, i32 0, i32 2, !dbg !280
  %7 = load i32, ptr %6, align 4, !dbg !280
  %8 = icmp eq i32 %7, 0, !dbg !280
  br i1 %8, label %9, label %15, !dbg !278

9:                                                ; preds = %2
  %10 = load ptr, ptr %3, align 4, !dbg !282
  %11 = getelementptr inbounds %struct.rec_mcslock_s, ptr %10, i32 0, i32 1, !dbg !282
  call void @vatomic32_write_rlx(ptr noundef %11, i32 noundef -1), !dbg !282
  %12 = load ptr, ptr %3, align 4, !dbg !282
  %13 = getelementptr inbounds %struct.rec_mcslock_s, ptr %12, i32 0, i32 0, !dbg !282
  %14 = load ptr, ptr %4, align 4, !dbg !282
  call void @mcslock_release(ptr noundef %13, ptr noundef %14), !dbg !282
  br label %20, !dbg !282

15:                                               ; preds = %2
  %16 = load ptr, ptr %3, align 4, !dbg !284
  %17 = getelementptr inbounds %struct.rec_mcslock_s, ptr %16, i32 0, i32 2, !dbg !284
  %18 = load i32, ptr %17, align 4, !dbg !284
  %19 = add i32 %18, -1, !dbg !284
  store i32 %19, ptr %17, align 4, !dbg !284
  br label %20

20:                                               ; preds = %15, %9
  ret void, !dbg !278
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !286 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !292, !DIExpression(), !293)
    #dbg_declare(ptr %3, !294, !DIExpression(), !295)
  %4 = load ptr, ptr %2, align 4, !dbg !296
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !297
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !298, !srcloc !299
  store i32 %6, ptr %3, align 4, !dbg !298
  %7 = load i32, ptr %3, align 4, !dbg !300
  ret i32 %7, !dbg !301
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_acquire(ptr noundef %0, ptr noundef %1) #0 !dbg !302 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !306, !DIExpression(), !307)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !308, !DIExpression(), !309)
    #dbg_declare(ptr %5, !310, !DIExpression(), !311)
  %6 = load ptr, ptr %4, align 4, !dbg !312
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !313
  call void @vatomicptr_write_rlx(ptr noundef %7, ptr noundef null), !dbg !314
  %8 = load ptr, ptr %4, align 4, !dbg !315
  %9 = getelementptr inbounds %struct.mcs_node_s, ptr %8, i32 0, i32 1, !dbg !316
  call void @vatomic32_write_rlx(ptr noundef %9, i32 noundef 1), !dbg !317
  %10 = load ptr, ptr %3, align 4, !dbg !318
  %11 = getelementptr inbounds %struct.mcslock_s, ptr %10, i32 0, i32 0, !dbg !319
  %12 = load ptr, ptr %4, align 4, !dbg !320
  %13 = call ptr @vatomicptr_xchg(ptr noundef %11, ptr noundef %12), !dbg !321
  store ptr %13, ptr %5, align 4, !dbg !322
  %14 = load ptr, ptr %5, align 4, !dbg !323
  %15 = icmp ne ptr %14, null, !dbg !323
  br i1 %15, label %16, label %23, !dbg !325

16:                                               ; preds = %2
  %17 = load ptr, ptr %5, align 4, !dbg !326
  %18 = getelementptr inbounds %struct.mcs_node_s, ptr %17, i32 0, i32 0, !dbg !328
  %19 = load ptr, ptr %4, align 4, !dbg !329
  call void @vatomicptr_write_rel(ptr noundef %18, ptr noundef %19), !dbg !330
  %20 = load ptr, ptr %4, align 4, !dbg !331
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 1, !dbg !332
  %22 = call i32 @vatomic32_await_eq_acq(ptr noundef %21, i32 noundef 0), !dbg !333
  br label %23, !dbg !334

23:                                               ; preds = %16, %2
  ret void, !dbg !335
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !336 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !340, !DIExpression(), !341)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !342, !DIExpression(), !343)
  %5 = load i32, ptr %4, align 4, !dbg !344
  %6 = load ptr, ptr %3, align 4, !dbg !345
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !346
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !347, !srcloc !348
  ret void, !dbg !349
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !350 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !354, !DIExpression(), !355)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !356, !DIExpression(), !357)
  %5 = load ptr, ptr %4, align 4, !dbg !358
  %6 = load ptr, ptr %3, align 4, !dbg !359
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !360
  call void asm sideeffect " \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !361, !srcloc !362
  ret void, !dbg !363
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_xchg(ptr noundef %0, ptr noundef %1) #0 !dbg !364 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !367, !DIExpression(), !368)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !369, !DIExpression(), !370)
    #dbg_declare(ptr %5, !371, !DIExpression(), !372)
    #dbg_declare(ptr %6, !373, !DIExpression(), !374)
  %7 = load ptr, ptr %4, align 4, !dbg !375
  %8 = load ptr, ptr %3, align 4, !dbg !376
  %9 = getelementptr inbounds %struct.vatomicptr_s, ptr %8, i32 0, i32 0, !dbg !377
  %10 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $3\0Astrex $1, $2, $3\0Acmp $1, #0 \0Abne 1b\0Admb ish \0A", "=&r,=&r,r,*Q,~{memory},~{cc}"(ptr %7, ptr elementtype(ptr) %9) #5, !dbg !378, !srcloc !379
  %11 = extractvalue { ptr, i32 } %10, 0, !dbg !378
  %12 = extractvalue { ptr, i32 } %10, 1, !dbg !378
  store ptr %11, ptr %5, align 4, !dbg !378
  store i32 %12, ptr %6, align 4, !dbg !378
  %13 = load ptr, ptr %5, align 4, !dbg !380
  ret ptr %13, !dbg !381
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomicptr_write_rel(ptr noundef %0, ptr noundef %1) #0 !dbg !382 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !383, !DIExpression(), !384)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !385, !DIExpression(), !386)
  %5 = load ptr, ptr %4, align 4, !dbg !387
  %6 = load ptr, ptr %3, align 4, !dbg !388
  %7 = getelementptr inbounds %struct.vatomicptr_s, ptr %6, i32 0, i32 0, !dbg !389
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(ptr %5, ptr elementtype(ptr) %7) #5, !dbg !390, !srcloc !391
  ret void, !dbg !392
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_eq_acq(ptr noundef %0, i32 noundef %1) #0 !dbg !393 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !397, !DIExpression(), !398)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !399, !DIExpression(), !400)
    #dbg_declare(ptr %5, !401, !DIExpression(), !402)
  %7 = load i32, ptr %4, align 4, !dbg !403
  store i32 %7, ptr %5, align 4, !dbg !402
    #dbg_declare(ptr %6, !404, !DIExpression(), !405)
  store i32 0, ptr %6, align 4, !dbg !405
  br label %8, !dbg !406

8:                                                ; preds = %13, %2
  %9 = load ptr, ptr %3, align 4, !dbg !406
  %10 = call i32 @vatomic32_read_acq(ptr noundef %9), !dbg !406
  store i32 %10, ptr %6, align 4, !dbg !406
  %11 = load i32, ptr %4, align 4, !dbg !406
  %12 = icmp ne i32 %10, %11, !dbg !406
  br i1 %12, label %13, label %15, !dbg !406

13:                                               ; preds = %8
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !407, !srcloc !409
  %14 = load i32, ptr %6, align 4, !dbg !410
  store i32 %14, ptr %5, align 4, !dbg !411
  br label %8, !dbg !406, !llvm.loop !412

15:                                               ; preds = %8
  %16 = load i32, ptr %5, align 4, !dbg !414
  ret i32 %16, !dbg !415
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !416 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !417, !DIExpression(), !418)
    #dbg_declare(ptr %3, !419, !DIExpression(), !420)
  %4 = load ptr, ptr %2, align 4, !dbg !421
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !422
  %6 = call i32 asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #5, !dbg !423, !srcloc !424
  store i32 %6, ptr %3, align 4, !dbg !423
  %7 = load i32, ptr %3, align 4, !dbg !425
  ret i32 %7, !dbg !426
}

; Function Attrs: noinline nounwind optnone
define internal void @mcslock_release(ptr noundef %0, ptr noundef %1) #0 !dbg !427 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !428, !DIExpression(), !429)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !430, !DIExpression(), !431)
    #dbg_declare(ptr %5, !432, !DIExpression(), !433)
  %6 = load ptr, ptr %4, align 4, !dbg !434
  %7 = getelementptr inbounds %struct.mcs_node_s, ptr %6, i32 0, i32 0, !dbg !436
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !437
  %9 = icmp eq ptr %8, null, !dbg !438
  br i1 %9, label %10, label %23, !dbg !439

10:                                               ; preds = %2
  %11 = load ptr, ptr %3, align 4, !dbg !440
  %12 = getelementptr inbounds %struct.mcslock_s, ptr %11, i32 0, i32 0, !dbg !442
  %13 = load ptr, ptr %4, align 4, !dbg !443
  %14 = call ptr @vatomicptr_cmpxchg_rel(ptr noundef %12, ptr noundef %13, ptr noundef null), !dbg !444
  store ptr %14, ptr %5, align 4, !dbg !445
  %15 = load ptr, ptr %5, align 4, !dbg !446
  %16 = load ptr, ptr %4, align 4, !dbg !448
  %17 = icmp eq ptr %15, %16, !dbg !449
  br i1 %17, label %18, label %19, !dbg !450

18:                                               ; preds = %10
  br label %29, !dbg !451

19:                                               ; preds = %10
  %20 = load ptr, ptr %4, align 4, !dbg !453
  %21 = getelementptr inbounds %struct.mcs_node_s, ptr %20, i32 0, i32 0, !dbg !454
  %22 = call ptr @vatomicptr_await_neq_rlx(ptr noundef %21, ptr noundef null), !dbg !455
  br label %23, !dbg !456

23:                                               ; preds = %19, %2
  %24 = load ptr, ptr %4, align 4, !dbg !457
  %25 = getelementptr inbounds %struct.mcs_node_s, ptr %24, i32 0, i32 0, !dbg !458
  %26 = call ptr @vatomicptr_read_acq(ptr noundef %25), !dbg !459
  store ptr %26, ptr %5, align 4, !dbg !460
  %27 = load ptr, ptr %5, align 4, !dbg !461
  %28 = getelementptr inbounds %struct.mcs_node_s, ptr %27, i32 0, i32 1, !dbg !462
  call void @vatomic32_write_rel(ptr noundef %28, i32 noundef 0), !dbg !463
  br label %29, !dbg !464

29:                                               ; preds = %23, %18
  ret void, !dbg !464
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_rlx(ptr noundef %0) #0 !dbg !465 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !470, !DIExpression(), !471)
    #dbg_declare(ptr %3, !472, !DIExpression(), !473)
  %4 = load ptr, ptr %2, align 4, !dbg !474
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !475
  %6 = call ptr asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !476, !srcloc !477
  store ptr %6, ptr %3, align 4, !dbg !476
  %7 = load ptr, ptr %3, align 4, !dbg !478
  ret ptr %7, !dbg !479
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_cmpxchg_rel(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !480 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !483, !DIExpression(), !484)
  store ptr %1, ptr %5, align 4
    #dbg_declare(ptr %5, !485, !DIExpression(), !486)
  store ptr %2, ptr %6, align 4
    #dbg_declare(ptr %6, !487, !DIExpression(), !488)
    #dbg_declare(ptr %7, !489, !DIExpression(), !490)
    #dbg_declare(ptr %8, !491, !DIExpression(), !492)
  %9 = load ptr, ptr %6, align 4, !dbg !493
  %10 = load ptr, ptr %5, align 4, !dbg !494
  %11 = load ptr, ptr %4, align 4, !dbg !495
  %12 = getelementptr inbounds %struct.vatomicptr_s, ptr %11, i32 0, i32 0, !dbg !496
  %13 = call { ptr, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(ptr %9, ptr %10, ptr elementtype(ptr) %12) #5, !dbg !497, !srcloc !498
  %14 = extractvalue { ptr, i32 } %13, 0, !dbg !497
  %15 = extractvalue { ptr, i32 } %13, 1, !dbg !497
  store ptr %14, ptr %7, align 4, !dbg !497
  store i32 %15, ptr %8, align 4, !dbg !497
  %16 = load ptr, ptr %7, align 4, !dbg !499
  ret ptr %16, !dbg !500
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_await_neq_rlx(ptr noundef %0, ptr noundef %1) #0 !dbg !501 {
  %3 = alloca ptr, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !504, !DIExpression(), !505)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !506, !DIExpression(), !507)
    #dbg_declare(ptr %5, !508, !DIExpression(), !509)
  store ptr null, ptr %5, align 4, !dbg !509
  br label %6, !dbg !510

6:                                                ; preds = %12, %2
  %7 = load ptr, ptr %3, align 4, !dbg !510
  %8 = call ptr @vatomicptr_read_rlx(ptr noundef %7), !dbg !510
  store ptr %8, ptr %5, align 4, !dbg !510
  %9 = load ptr, ptr %5, align 4, !dbg !510
  %10 = load ptr, ptr %4, align 4, !dbg !510
  %11 = icmp eq ptr %9, %10, !dbg !510
  br i1 %11, label %12, label %13, !dbg !510

12:                                               ; preds = %6
  call void asm sideeffect "yield", "~{memory}"() #5, !dbg !511, !srcloc !513
  br label %6, !dbg !510, !llvm.loop !514

13:                                               ; preds = %6
  %14 = load ptr, ptr %5, align 4, !dbg !516
  ret ptr %14, !dbg !517
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vatomicptr_read_acq(ptr noundef %0) #0 !dbg !518 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !519, !DIExpression(), !520)
    #dbg_declare(ptr %3, !521, !DIExpression(), !522)
  %4 = load ptr, ptr %2, align 4, !dbg !523
  %5 = getelementptr inbounds %struct.vatomicptr_s, ptr %4, i32 0, i32 0, !dbg !524
  %6 = call ptr asm sideeffect "ldr $0, $1 \0Admb ish\0A", "=&r,*Q,~{memory}"(ptr elementtype(ptr) %5) #5, !dbg !525, !srcloc !526
  store ptr %6, ptr %3, align 4, !dbg !525
  %7 = load ptr, ptr %3, align 4, !dbg !527
  ret ptr %7, !dbg !528
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !529 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !530, !DIExpression(), !531)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !532, !DIExpression(), !533)
  %5 = load i32, ptr %4, align 4, !dbg !534
  %6 = load ptr, ptr %3, align 4, !dbg !535
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !536
  call void asm sideeffect "dmb ish \0Astr $0, $1\0A \0A", "r,*Q,~{memory}"(i32 %5, ptr elementtype(i32) %7) #5, !dbg !537, !srcloc !538
  ret void, !dbg !539
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { cold noreturn nounwind }
attributes #5 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!92, !93, !94, !95, !96, !97, !98}
!llvm.ident = !{!99}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !35, line: 105, type: !27, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !32, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/test/spinlock/rec_mcslock.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "47bd7180a7fa638ba7960340a481eece")
!4 = !{!5, !6, !11}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcs_node_t", file: !13, line: 35, baseType: !14)
!13 = !DIFile(filename: "libvsync/include/vsync/spinlock/mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9d99c35ff9bf408394d7b0e7228e6dd0")
!14 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcs_node_s", file: !13, line: 32, size: 1024, align: 1024, elements: !15)
!15 = !{!16, !22}
!16 = !DIDerivedType(tag: DW_TAG_member, name: "next", scope: !14, file: !13, line: 33, baseType: !17, size: 32, align: 32)
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomicptr_t", file: !18, line: 45, baseType: !19)
!18 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!19 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomicptr_s", file: !18, line: 43, size: 32, align: 32, elements: !20)
!20 = !{!21}
!21 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !19, file: !18, line: 44, baseType: !5, size: 32)
!22 = !DIDerivedType(tag: DW_TAG_member, name: "locked", scope: !14, file: !13, line: 34, baseType: !23, size: 32, align: 32, offset: 32)
!23 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !18, line: 35, baseType: !24)
!24 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !18, line: 33, size: 32, align: 32, elements: !25)
!25 = !{!26}
!26 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !24, file: !18, line: 34, baseType: !27, size: 32)
!27 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !28)
!28 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !29, line: 26, baseType: !30)
!29 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !31, line: 42, baseType: !10)
!31 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!32 = !{!33, !40, !45, !49, !54, !68, !0, !73, !75, !80, !85, !87}
!33 = !DIGlobalVariableExpression(var: !34, expr: !DIExpression())
!34 = distinct !DIGlobalVariable(scope: null, file: !35, line: 117, type: !36, isLocal: true, isDefinition: true)
!35 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!36 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 136, elements: !38)
!37 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!38 = !{!39}
!39 = !DISubrange(count: 17)
!40 = !DIGlobalVariableExpression(var: !41, expr: !DIExpression())
!41 = distinct !DIGlobalVariable(scope: null, file: !35, line: 117, type: !42, isLocal: true, isDefinition: true)
!42 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 408, elements: !43)
!43 = !{!44}
!44 = !DISubrange(count: 51)
!45 = !DIGlobalVariableExpression(var: !46, expr: !DIExpression())
!46 = distinct !DIGlobalVariable(scope: null, file: !35, line: 117, type: !47, isLocal: true, isDefinition: true)
!47 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 136, elements: !38)
!48 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !37)
!49 = !DIGlobalVariableExpression(var: !50, expr: !DIExpression())
!50 = distinct !DIGlobalVariable(scope: null, file: !35, line: 118, type: !51, isLocal: true, isDefinition: true)
!51 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 176, elements: !52)
!52 = !{!53}
!53 = !DISubrange(count: 22)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !56, line: 11, type: !57, isLocal: false, isDefinition: true)
!56 = !DIFile(filename: "libvsync/test/spinlock/rec_mcslock.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "47bd7180a7fa638ba7960340a481eece")
!57 = !DIDerivedType(tag: DW_TAG_typedef, name: "rec_mcslock_t", file: !58, line: 76, baseType: !59)
!58 = !DIFile(filename: "libvsync/include/vsync/spinlock/rec_mcslock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "bbdf13c89f7f9ef58783e7be9e852e2c")
!59 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "rec_mcslock_s", file: !58, line: 76, size: 2048, align: 1024, elements: !60)
!60 = !{!61, !66, !67}
!61 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !59, file: !58, line: 76, baseType: !62, size: 1024, align: 1024)
!62 = !DIDerivedType(tag: DW_TAG_typedef, name: "mcslock_t", file: !13, line: 40, baseType: !63)
!63 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "mcslock_s", file: !13, line: 38, size: 1024, align: 1024, elements: !64)
!64 = !{!65}
!65 = !DIDerivedType(tag: DW_TAG_member, name: "tail", scope: !63, file: !13, line: 39, baseType: !17, size: 32, align: 32)
!66 = !DIDerivedType(tag: DW_TAG_member, name: "owner", scope: !59, file: !58, line: 76, baseType: !23, size: 32, align: 32, offset: 1024)
!67 = !DIDerivedType(tag: DW_TAG_member, name: "count", scope: !59, file: !58, line: 76, baseType: !27, size: 32, offset: 1056)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(name: "nodes", scope: !2, file: !56, line: 12, type: !70, isLocal: false, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !14, size: 3072, align: 1024, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 3)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !35, line: 106, type: !27, isLocal: true, isDefinition: true)
!75 = !DIGlobalVariableExpression(var: !76, expr: !DIExpression())
!76 = distinct !DIGlobalVariable(scope: null, file: !58, line: 76, type: !77, isLocal: true, isDefinition: true)
!77 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 184, elements: !78)
!78 = !{!79}
!79 = !DISubrange(count: 23)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(scope: null, file: !58, line: 76, type: !82, isLocal: true, isDefinition: true)
!82 = !DICompositeType(tag: DW_TAG_array_type, baseType: !37, size: 384, elements: !83)
!83 = !{!84}
!84 = !DISubrange(count: 48)
!85 = !DIGlobalVariableExpression(var: !86, expr: !DIExpression())
!86 = distinct !DIGlobalVariable(scope: null, file: !58, line: 76, type: !42, isLocal: true, isDefinition: true)
!87 = !DIGlobalVariableExpression(var: !88, expr: !DIExpression())
!88 = distinct !DIGlobalVariable(scope: null, file: !58, line: 76, type: !89, isLocal: true, isDefinition: true)
!89 = !DICompositeType(tag: DW_TAG_array_type, baseType: !48, size: 536, elements: !90)
!90 = !{!91}
!91 = !DISubrange(count: 67)
!92 = !{i32 7, !"Dwarf Version", i32 5}
!93 = !{i32 2, !"Debug Info Version", i32 3}
!94 = !{i32 1, !"wchar_size", i32 4}
!95 = !{i32 1, !"min_enum_size", i32 4}
!96 = !{i32 8, !"PIC Level", i32 2}
!97 = !{i32 7, !"PIE Level", i32 2}
!98 = !{i32 7, !"frame-pointer", i32 2}
!99 = !{!"Debian clang version 19.1.7 (3+b1)"}
!100 = distinct !DISubprogram(name: "init", scope: !35, file: !35, line: 73, type: !101, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!101 = !DISubroutineType(types: !102)
!102 = !{null}
!103 = !DILocation(line: 75, column: 1, scope: !100)
!104 = distinct !DISubprogram(name: "post", scope: !35, file: !35, line: 82, type: !101, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!105 = !DILocation(line: 84, column: 1, scope: !104)
!106 = distinct !DISubprogram(name: "fini", scope: !35, file: !35, line: 91, type: !101, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!107 = !DILocation(line: 93, column: 1, scope: !106)
!108 = distinct !DISubprogram(name: "cs", scope: !35, file: !35, line: 109, type: !101, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!109 = !DILocation(line: 111, column: 11, scope: !108)
!110 = !DILocation(line: 112, column: 11, scope: !108)
!111 = !DILocation(line: 113, column: 1, scope: !108)
!112 = distinct !DISubprogram(name: "check", scope: !35, file: !35, line: 115, type: !101, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!113 = !DILocation(line: 117, column: 5, scope: !114)
!114 = distinct !DILexicalBlock(scope: !115, file: !35, line: 117, column: 5)
!115 = distinct !DILexicalBlock(scope: !112, file: !35, line: 117, column: 5)
!116 = !DILocation(line: 117, column: 5, scope: !115)
!117 = !DILocation(line: 118, column: 5, scope: !118)
!118 = distinct !DILexicalBlock(scope: !119, file: !35, line: 118, column: 5)
!119 = distinct !DILexicalBlock(scope: !112, file: !35, line: 118, column: 5)
!120 = !DILocation(line: 118, column: 5, scope: !119)
!121 = !DILocation(line: 119, column: 1, scope: !112)
!122 = distinct !DISubprogram(name: "main", scope: !35, file: !35, line: 145, type: !123, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !126)
!123 = !DISubroutineType(types: !124)
!124 = !{!125}
!125 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!126 = !{}
!127 = !DILocalVariable(name: "t", scope: !122, file: !35, line: 147, type: !128)
!128 = !DICompositeType(tag: DW_TAG_array_type, baseType: !129, size: 96, elements: !71)
!129 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !130, line: 27, baseType: !131)
!130 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!131 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!132 = !DILocation(line: 147, column: 15, scope: !122)
!133 = !DILocation(line: 154, column: 5, scope: !122)
!134 = !DILocalVariable(name: "i", scope: !135, file: !35, line: 156, type: !6)
!135 = distinct !DILexicalBlock(scope: !122, file: !35, line: 156, column: 5)
!136 = !DILocation(line: 156, column: 21, scope: !135)
!137 = !DILocation(line: 156, column: 10, scope: !135)
!138 = !DILocation(line: 156, column: 28, scope: !139)
!139 = distinct !DILexicalBlock(scope: !135, file: !35, line: 156, column: 5)
!140 = !DILocation(line: 156, column: 30, scope: !139)
!141 = !DILocation(line: 156, column: 5, scope: !135)
!142 = !DILocation(line: 157, column: 33, scope: !143)
!143 = distinct !DILexicalBlock(scope: !139, file: !35, line: 156, column: 47)
!144 = !DILocation(line: 157, column: 31, scope: !143)
!145 = !DILocation(line: 157, column: 53, scope: !143)
!146 = !DILocation(line: 157, column: 45, scope: !143)
!147 = !DILocation(line: 157, column: 15, scope: !143)
!148 = !DILocation(line: 158, column: 5, scope: !143)
!149 = !DILocation(line: 156, column: 43, scope: !139)
!150 = !DILocation(line: 156, column: 5, scope: !139)
!151 = distinct !{!151, !141, !152, !153}
!152 = !DILocation(line: 158, column: 5, scope: !135)
!153 = !{!"llvm.loop.mustprogress"}
!154 = !DILocation(line: 160, column: 5, scope: !122)
!155 = !DILocalVariable(name: "i", scope: !156, file: !35, line: 162, type: !6)
!156 = distinct !DILexicalBlock(scope: !122, file: !35, line: 162, column: 5)
!157 = !DILocation(line: 162, column: 21, scope: !156)
!158 = !DILocation(line: 162, column: 10, scope: !156)
!159 = !DILocation(line: 162, column: 28, scope: !160)
!160 = distinct !DILexicalBlock(scope: !156, file: !35, line: 162, column: 5)
!161 = !DILocation(line: 162, column: 30, scope: !160)
!162 = !DILocation(line: 162, column: 5, scope: !156)
!163 = !DILocation(line: 163, column: 30, scope: !164)
!164 = distinct !DILexicalBlock(scope: !160, file: !35, line: 162, column: 47)
!165 = !DILocation(line: 163, column: 28, scope: !164)
!166 = !DILocation(line: 163, column: 15, scope: !164)
!167 = !DILocation(line: 164, column: 5, scope: !164)
!168 = !DILocation(line: 162, column: 43, scope: !160)
!169 = !DILocation(line: 162, column: 5, scope: !160)
!170 = distinct !{!170, !162, !171, !153}
!171 = !DILocation(line: 164, column: 5, scope: !156)
!172 = !DILocation(line: 171, column: 5, scope: !122)
!173 = !DILocation(line: 172, column: 5, scope: !122)
!174 = !DILocation(line: 174, column: 5, scope: !122)
!175 = distinct !DISubprogram(name: "run", scope: !35, file: !35, line: 123, type: !176, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!176 = !DISubroutineType(types: !177)
!177 = !{!5, !5}
!178 = !DILocalVariable(name: "arg", arg: 1, scope: !175, file: !35, line: 123, type: !5)
!179 = !DILocation(line: 123, column: 11, scope: !175)
!180 = !DILocalVariable(name: "tid", scope: !175, file: !35, line: 125, type: !27)
!181 = !DILocation(line: 125, column: 15, scope: !175)
!182 = !DILocation(line: 125, column: 33, scope: !175)
!183 = !DILocation(line: 125, column: 21, scope: !175)
!184 = !DILocalVariable(name: "i", scope: !185, file: !35, line: 129, type: !125)
!185 = distinct !DILexicalBlock(scope: !175, file: !35, line: 129, column: 5)
!186 = !DILocation(line: 129, column: 14, scope: !185)
!187 = !DILocation(line: 129, column: 10, scope: !185)
!188 = !DILocation(line: 129, column: 21, scope: !189)
!189 = distinct !DILexicalBlock(scope: !185, file: !35, line: 129, column: 5)
!190 = !DILocation(line: 129, column: 23, scope: !189)
!191 = !DILocation(line: 129, column: 28, scope: !189)
!192 = !DILocation(line: 129, column: 31, scope: !189)
!193 = !DILocation(line: 0, scope: !189)
!194 = !DILocation(line: 129, column: 5, scope: !185)
!195 = !DILocalVariable(name: "j", scope: !196, file: !35, line: 133, type: !125)
!196 = distinct !DILexicalBlock(scope: !197, file: !35, line: 133, column: 9)
!197 = distinct !DILexicalBlock(scope: !189, file: !35, line: 129, column: 63)
!198 = !DILocation(line: 133, column: 18, scope: !196)
!199 = !DILocation(line: 133, column: 14, scope: !196)
!200 = !DILocation(line: 133, column: 25, scope: !201)
!201 = distinct !DILexicalBlock(scope: !196, file: !35, line: 133, column: 9)
!202 = !DILocation(line: 133, column: 27, scope: !201)
!203 = !DILocation(line: 133, column: 32, scope: !201)
!204 = !DILocation(line: 133, column: 35, scope: !201)
!205 = !DILocation(line: 0, scope: !201)
!206 = !DILocation(line: 133, column: 9, scope: !196)
!207 = !DILocation(line: 134, column: 21, scope: !208)
!208 = distinct !DILexicalBlock(scope: !201, file: !35, line: 133, column: 67)
!209 = !DILocation(line: 134, column: 13, scope: !208)
!210 = !DILocation(line: 135, column: 13, scope: !208)
!211 = !DILocation(line: 136, column: 9, scope: !208)
!212 = !DILocation(line: 133, column: 63, scope: !201)
!213 = !DILocation(line: 133, column: 9, scope: !201)
!214 = distinct !{!214, !206, !215, !153}
!215 = !DILocation(line: 136, column: 9, scope: !196)
!216 = !DILocalVariable(name: "j", scope: !217, file: !35, line: 137, type: !125)
!217 = distinct !DILexicalBlock(scope: !197, file: !35, line: 137, column: 9)
!218 = !DILocation(line: 137, column: 18, scope: !217)
!219 = !DILocation(line: 137, column: 14, scope: !217)
!220 = !DILocation(line: 137, column: 25, scope: !221)
!221 = distinct !DILexicalBlock(scope: !217, file: !35, line: 137, column: 9)
!222 = !DILocation(line: 137, column: 27, scope: !221)
!223 = !DILocation(line: 137, column: 32, scope: !221)
!224 = !DILocation(line: 137, column: 35, scope: !221)
!225 = !DILocation(line: 0, scope: !221)
!226 = !DILocation(line: 137, column: 9, scope: !217)
!227 = !DILocation(line: 138, column: 21, scope: !228)
!228 = distinct !DILexicalBlock(scope: !221, file: !35, line: 137, column: 67)
!229 = !DILocation(line: 138, column: 13, scope: !228)
!230 = !DILocation(line: 139, column: 9, scope: !228)
!231 = !DILocation(line: 137, column: 63, scope: !221)
!232 = !DILocation(line: 137, column: 9, scope: !221)
!233 = distinct !{!233, !226, !234, !153}
!234 = !DILocation(line: 139, column: 9, scope: !217)
!235 = !DILocation(line: 140, column: 5, scope: !197)
!236 = !DILocation(line: 129, column: 59, scope: !189)
!237 = !DILocation(line: 129, column: 5, scope: !189)
!238 = distinct !{!238, !194, !239, !153}
!239 = !DILocation(line: 140, column: 5, scope: !185)
!240 = !DILocation(line: 141, column: 5, scope: !175)
!241 = distinct !DISubprogram(name: "acquire", scope: !56, file: !56, line: 15, type: !242, scopeLine: 16, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !126)
!242 = !DISubroutineType(types: !243)
!243 = !{null, !27}
!244 = !DILocalVariable(name: "tid", arg: 1, scope: !241, file: !56, line: 15, type: !27)
!245 = !DILocation(line: 15, column: 19, scope: !241)
!246 = !DILocation(line: 17, column: 32, scope: !241)
!247 = !DILocation(line: 17, column: 44, scope: !241)
!248 = !DILocation(line: 17, column: 38, scope: !241)
!249 = !DILocation(line: 17, column: 5, scope: !241)
!250 = !DILocation(line: 18, column: 1, scope: !241)
!251 = distinct !DISubprogram(name: "rec_mcslock_acquire", scope: !58, file: !58, line: 76, type: !252, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!252 = !DISubroutineType(types: !253)
!253 = !{null, !254, !27, !11}
!254 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !57, size: 32)
!255 = !DILocalVariable(name: "l", arg: 1, scope: !251, file: !58, line: 76, type: !254)
!256 = !DILocation(line: 76, column: 1, scope: !251)
!257 = !DILocalVariable(name: "id", arg: 2, scope: !251, file: !58, line: 76, type: !27)
!258 = !DILocalVariable(name: "ctx", arg: 3, scope: !251, file: !58, line: 76, type: !11)
!259 = !DILocation(line: 76, column: 1, scope: !260)
!260 = distinct !DILexicalBlock(scope: !261, file: !58, line: 76, column: 1)
!261 = distinct !DILexicalBlock(scope: !251, file: !58, line: 76, column: 1)
!262 = !DILocation(line: 76, column: 1, scope: !261)
!263 = !DILocation(line: 76, column: 1, scope: !264)
!264 = distinct !DILexicalBlock(scope: !251, file: !58, line: 76, column: 1)
!265 = !DILocation(line: 76, column: 1, scope: !266)
!266 = distinct !DILexicalBlock(scope: !264, file: !58, line: 76, column: 1)
!267 = distinct !DISubprogram(name: "release", scope: !56, file: !56, line: 21, type: !242, scopeLine: 22, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !126)
!268 = !DILocalVariable(name: "tid", arg: 1, scope: !267, file: !56, line: 21, type: !27)
!269 = !DILocation(line: 21, column: 19, scope: !267)
!270 = !DILocation(line: 23, column: 39, scope: !267)
!271 = !DILocation(line: 23, column: 33, scope: !267)
!272 = !DILocation(line: 23, column: 5, scope: !267)
!273 = !DILocation(line: 24, column: 1, scope: !267)
!274 = distinct !DISubprogram(name: "rec_mcslock_release", scope: !58, file: !58, line: 76, type: !275, scopeLine: 76, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!275 = !DISubroutineType(types: !276)
!276 = !{null, !254, !11}
!277 = !DILocalVariable(name: "l", arg: 1, scope: !274, file: !58, line: 76, type: !254)
!278 = !DILocation(line: 76, column: 1, scope: !274)
!279 = !DILocalVariable(name: "ctx", arg: 2, scope: !274, file: !58, line: 76, type: !11)
!280 = !DILocation(line: 76, column: 1, scope: !281)
!281 = distinct !DILexicalBlock(scope: !274, file: !58, line: 76, column: 1)
!282 = !DILocation(line: 76, column: 1, scope: !283)
!283 = distinct !DILexicalBlock(scope: !281, file: !58, line: 76, column: 1)
!284 = !DILocation(line: 76, column: 1, scope: !285)
!285 = distinct !DILexicalBlock(scope: !281, file: !58, line: 76, column: 1)
!286 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !287, file: !287, line: 111, type: !288, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!287 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!288 = !DISubroutineType(types: !289)
!289 = !{!27, !290}
!290 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !291, size: 32)
!291 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !23)
!292 = !DILocalVariable(name: "a", arg: 1, scope: !286, file: !287, line: 111, type: !290)
!293 = !DILocation(line: 111, column: 39, scope: !286)
!294 = !DILocalVariable(name: "val", scope: !286, file: !287, line: 113, type: !27)
!295 = !DILocation(line: 113, column: 15, scope: !286)
!296 = !DILocation(line: 118, column: 19, scope: !286)
!297 = !DILocation(line: 118, column: 22, scope: !286)
!298 = !DILocation(line: 114, column: 5, scope: !286)
!299 = !{i64 393098, i64 393127}
!300 = !DILocation(line: 120, column: 12, scope: !286)
!301 = !DILocation(line: 120, column: 5, scope: !286)
!302 = distinct !DISubprogram(name: "mcslock_acquire", scope: !13, file: !13, line: 89, type: !303, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!303 = !DISubroutineType(types: !304)
!304 = !{null, !305, !11}
!305 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !62, size: 32)
!306 = !DILocalVariable(name: "l", arg: 1, scope: !302, file: !13, line: 89, type: !305)
!307 = !DILocation(line: 89, column: 28, scope: !302)
!308 = !DILocalVariable(name: "node", arg: 2, scope: !302, file: !13, line: 89, type: !11)
!309 = !DILocation(line: 89, column: 43, scope: !302)
!310 = !DILocalVariable(name: "pred", scope: !302, file: !13, line: 91, type: !11)
!311 = !DILocation(line: 91, column: 17, scope: !302)
!312 = !DILocation(line: 93, column: 27, scope: !302)
!313 = !DILocation(line: 93, column: 33, scope: !302)
!314 = !DILocation(line: 93, column: 5, scope: !302)
!315 = !DILocation(line: 94, column: 26, scope: !302)
!316 = !DILocation(line: 94, column: 32, scope: !302)
!317 = !DILocation(line: 94, column: 5, scope: !302)
!318 = !DILocation(line: 96, column: 43, scope: !302)
!319 = !DILocation(line: 96, column: 46, scope: !302)
!320 = !DILocation(line: 96, column: 52, scope: !302)
!321 = !DILocation(line: 96, column: 26, scope: !302)
!322 = !DILocation(line: 96, column: 10, scope: !302)
!323 = !DILocation(line: 97, column: 9, scope: !324)
!324 = distinct !DILexicalBlock(scope: !302, file: !13, line: 97, column: 9)
!325 = !DILocation(line: 97, column: 9, scope: !302)
!326 = !DILocation(line: 98, column: 31, scope: !327)
!327 = distinct !DILexicalBlock(scope: !324, file: !13, line: 97, column: 15)
!328 = !DILocation(line: 98, column: 37, scope: !327)
!329 = !DILocation(line: 98, column: 43, scope: !327)
!330 = !DILocation(line: 98, column: 9, scope: !327)
!331 = !DILocation(line: 99, column: 33, scope: !327)
!332 = !DILocation(line: 99, column: 39, scope: !327)
!333 = !DILocation(line: 99, column: 9, scope: !327)
!334 = !DILocation(line: 100, column: 5, scope: !327)
!335 = !DILocation(line: 101, column: 1, scope: !302)
!336 = distinct !DISubprogram(name: "vatomic32_write_rlx", scope: !287, file: !287, line: 271, type: !337, scopeLine: 272, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!337 = !DISubroutineType(types: !338)
!338 = !{null, !339, !27}
!339 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !23, size: 32)
!340 = !DILocalVariable(name: "a", arg: 1, scope: !336, file: !287, line: 271, type: !339)
!341 = !DILocation(line: 271, column: 34, scope: !336)
!342 = !DILocalVariable(name: "v", arg: 2, scope: !336, file: !287, line: 271, type: !27)
!343 = !DILocation(line: 271, column: 47, scope: !336)
!344 = !DILocation(line: 278, column: 19, scope: !336)
!345 = !DILocation(line: 278, column: 31, scope: !336)
!346 = !DILocation(line: 278, column: 34, scope: !336)
!347 = !DILocation(line: 273, column: 5, scope: !336)
!348 = !{i64 397427, i64 397442, i64 397469}
!349 = !DILocation(line: 280, column: 1, scope: !336)
!350 = distinct !DISubprogram(name: "vatomicptr_write_rlx", scope: !287, file: !287, line: 322, type: !351, scopeLine: 323, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!351 = !DISubroutineType(types: !352)
!352 = !{null, !353, !5}
!353 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !17, size: 32)
!354 = !DILocalVariable(name: "a", arg: 1, scope: !350, file: !287, line: 322, type: !353)
!355 = !DILocation(line: 322, column: 36, scope: !350)
!356 = !DILocalVariable(name: "v", arg: 2, scope: !350, file: !287, line: 322, type: !5)
!357 = !DILocation(line: 322, column: 45, scope: !350)
!358 = !DILocation(line: 329, column: 19, scope: !350)
!359 = !DILocation(line: 329, column: 31, scope: !350)
!360 = !DILocation(line: 329, column: 34, scope: !350)
!361 = !DILocation(line: 324, column: 5, scope: !350)
!362 = !{i64 398839, i64 398854, i64 398881}
!363 = !DILocation(line: 331, column: 1, scope: !350)
!364 = distinct !DISubprogram(name: "vatomicptr_xchg", scope: !287, file: !287, line: 504, type: !365, scopeLine: 505, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!365 = !DISubroutineType(types: !366)
!366 = !{!5, !353, !5}
!367 = !DILocalVariable(name: "a", arg: 1, scope: !364, file: !287, line: 504, type: !353)
!368 = !DILocation(line: 504, column: 31, scope: !364)
!369 = !DILocalVariable(name: "v", arg: 2, scope: !364, file: !287, line: 504, type: !5)
!370 = !DILocation(line: 504, column: 40, scope: !364)
!371 = !DILocalVariable(name: "old", scope: !364, file: !287, line: 506, type: !5)
!372 = !DILocation(line: 506, column: 11, scope: !364)
!373 = !DILocalVariable(name: "tmp", scope: !364, file: !287, line: 507, type: !27)
!374 = !DILocation(line: 507, column: 15, scope: !364)
!375 = !DILocation(line: 517, column: 22, scope: !364)
!376 = !DILocation(line: 517, column: 34, scope: !364)
!377 = !DILocation(line: 517, column: 37, scope: !364)
!378 = !DILocation(line: 508, column: 5, scope: !364)
!379 = !{i64 404078, i64 404100, i64 404115, i64 404147, i64 404187, i64 404215, i64 404234}
!380 = !DILocation(line: 519, column: 12, scope: !364)
!381 = !DILocation(line: 519, column: 5, scope: !364)
!382 = distinct !DISubprogram(name: "vatomicptr_write_rel", scope: !287, file: !287, line: 305, type: !351, scopeLine: 306, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!383 = !DILocalVariable(name: "a", arg: 1, scope: !382, file: !287, line: 305, type: !353)
!384 = !DILocation(line: 305, column: 36, scope: !382)
!385 = !DILocalVariable(name: "v", arg: 2, scope: !382, file: !287, line: 305, type: !5)
!386 = !DILocation(line: 305, column: 45, scope: !382)
!387 = !DILocation(line: 312, column: 19, scope: !382)
!388 = !DILocation(line: 312, column: 31, scope: !382)
!389 = !DILocation(line: 312, column: 34, scope: !382)
!390 = !DILocation(line: 307, column: 5, scope: !382)
!391 = !{i64 398363, i64 398385, i64 398412}
!392 = !DILocation(line: 314, column: 1, scope: !382)
!393 = distinct !DISubprogram(name: "vatomic32_await_eq_acq", scope: !394, file: !394, line: 4390, type: !395, scopeLine: 4391, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!394 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!395 = !DISubroutineType(types: !396)
!396 = !{!27, !290, !27}
!397 = !DILocalVariable(name: "a", arg: 1, scope: !393, file: !394, line: 4390, type: !290)
!398 = !DILocation(line: 4390, column: 43, scope: !393)
!399 = !DILocalVariable(name: "c", arg: 2, scope: !393, file: !394, line: 4390, type: !27)
!400 = !DILocation(line: 4390, column: 56, scope: !393)
!401 = !DILocalVariable(name: "ret", scope: !393, file: !394, line: 4392, type: !27)
!402 = !DILocation(line: 4392, column: 15, scope: !393)
!403 = !DILocation(line: 4392, column: 21, scope: !393)
!404 = !DILocalVariable(name: "o", scope: !393, file: !394, line: 4393, type: !27)
!405 = !DILocation(line: 4393, column: 15, scope: !393)
!406 = !DILocation(line: 4394, column: 5, scope: !393)
!407 = !DILocation(line: 4395, column: 9, scope: !408)
!408 = distinct !DILexicalBlock(scope: !393, file: !394, line: 4394, column: 52)
!409 = !{i64 2148171065}
!410 = !DILocation(line: 4396, column: 15, scope: !408)
!411 = !DILocation(line: 4396, column: 13, scope: !408)
!412 = distinct !{!412, !406, !413, !153}
!413 = !DILocation(line: 4397, column: 5, scope: !393)
!414 = !DILocation(line: 4398, column: 12, scope: !393)
!415 = !DILocation(line: 4398, column: 5, scope: !393)
!416 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !287, file: !287, line: 93, type: !288, scopeLine: 94, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!417 = !DILocalVariable(name: "a", arg: 1, scope: !416, file: !287, line: 93, type: !290)
!418 = !DILocation(line: 93, column: 39, scope: !416)
!419 = !DILocalVariable(name: "val", scope: !416, file: !287, line: 95, type: !27)
!420 = !DILocation(line: 95, column: 15, scope: !416)
!421 = !DILocation(line: 100, column: 19, scope: !416)
!422 = !DILocation(line: 100, column: 22, scope: !416)
!423 = !DILocation(line: 96, column: 5, scope: !416)
!424 = !{i64 392605, i64 392634}
!425 = !DILocation(line: 102, column: 12, scope: !416)
!426 = !DILocation(line: 102, column: 5, scope: !416)
!427 = distinct !DISubprogram(name: "mcslock_release", scope: !13, file: !13, line: 110, type: !303, scopeLine: 111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!428 = !DILocalVariable(name: "l", arg: 1, scope: !427, file: !13, line: 110, type: !305)
!429 = !DILocation(line: 110, column: 28, scope: !427)
!430 = !DILocalVariable(name: "node", arg: 2, scope: !427, file: !13, line: 110, type: !11)
!431 = !DILocation(line: 110, column: 43, scope: !427)
!432 = !DILocalVariable(name: "next", scope: !427, file: !13, line: 112, type: !11)
!433 = !DILocation(line: 112, column: 17, scope: !427)
!434 = !DILocation(line: 114, column: 30, scope: !435)
!435 = distinct !DILexicalBlock(scope: !427, file: !13, line: 114, column: 9)
!436 = !DILocation(line: 114, column: 36, scope: !435)
!437 = !DILocation(line: 114, column: 9, scope: !435)
!438 = !DILocation(line: 114, column: 42, scope: !435)
!439 = !DILocation(line: 114, column: 9, scope: !427)
!440 = !DILocation(line: 115, column: 54, scope: !441)
!441 = distinct !DILexicalBlock(scope: !435, file: !13, line: 114, column: 51)
!442 = !DILocation(line: 115, column: 57, scope: !441)
!443 = !DILocation(line: 115, column: 63, scope: !441)
!444 = !DILocation(line: 115, column: 30, scope: !441)
!445 = !DILocation(line: 115, column: 14, scope: !441)
!446 = !DILocation(line: 116, column: 13, scope: !447)
!447 = distinct !DILexicalBlock(scope: !441, file: !13, line: 116, column: 13)
!448 = !DILocation(line: 116, column: 21, scope: !447)
!449 = !DILocation(line: 116, column: 18, scope: !447)
!450 = !DILocation(line: 116, column: 13, scope: !441)
!451 = !DILocation(line: 117, column: 13, scope: !452)
!452 = distinct !DILexicalBlock(scope: !447, file: !13, line: 116, column: 27)
!453 = !DILocation(line: 119, column: 35, scope: !441)
!454 = !DILocation(line: 119, column: 41, scope: !441)
!455 = !DILocation(line: 119, column: 9, scope: !441)
!456 = !DILocation(line: 120, column: 5, scope: !441)
!457 = !DILocation(line: 121, column: 47, scope: !427)
!458 = !DILocation(line: 121, column: 53, scope: !427)
!459 = !DILocation(line: 121, column: 26, scope: !427)
!460 = !DILocation(line: 121, column: 10, scope: !427)
!461 = !DILocation(line: 122, column: 26, scope: !427)
!462 = !DILocation(line: 122, column: 32, scope: !427)
!463 = !DILocation(line: 122, column: 5, scope: !427)
!464 = !DILocation(line: 123, column: 1, scope: !427)
!465 = distinct !DISubprogram(name: "vatomicptr_read_rlx", scope: !287, file: !287, line: 219, type: !466, scopeLine: 220, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!466 = !DISubroutineType(types: !467)
!467 = !{!5, !468}
!468 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !469, size: 32)
!469 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !17)
!470 = !DILocalVariable(name: "a", arg: 1, scope: !465, file: !287, line: 219, type: !468)
!471 = !DILocation(line: 219, column: 41, scope: !465)
!472 = !DILocalVariable(name: "val", scope: !465, file: !287, line: 221, type: !5)
!473 = !DILocation(line: 221, column: 11, scope: !465)
!474 = !DILocation(line: 226, column: 19, scope: !465)
!475 = !DILocation(line: 226, column: 22, scope: !465)
!476 = !DILocation(line: 222, column: 5, scope: !465)
!477 = !{i64 396013, i64 396042}
!478 = !DILocation(line: 228, column: 12, scope: !465)
!479 = !DILocation(line: 228, column: 5, scope: !465)
!480 = distinct !DISubprogram(name: "vatomicptr_cmpxchg_rel", scope: !287, file: !287, line: 858, type: !481, scopeLine: 859, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!481 = !DISubroutineType(types: !482)
!482 = !{!5, !353, !5, !5}
!483 = !DILocalVariable(name: "a", arg: 1, scope: !480, file: !287, line: 858, type: !353)
!484 = !DILocation(line: 858, column: 38, scope: !480)
!485 = !DILocalVariable(name: "e", arg: 2, scope: !480, file: !287, line: 858, type: !5)
!486 = !DILocation(line: 858, column: 47, scope: !480)
!487 = !DILocalVariable(name: "v", arg: 3, scope: !480, file: !287, line: 858, type: !5)
!488 = !DILocation(line: 858, column: 56, scope: !480)
!489 = !DILocalVariable(name: "old", scope: !480, file: !287, line: 860, type: !5)
!490 = !DILocation(line: 860, column: 11, scope: !480)
!491 = !DILocalVariable(name: "tmp", scope: !480, file: !287, line: 861, type: !27)
!492 = !DILocation(line: 861, column: 15, scope: !480)
!493 = !DILocation(line: 874, column: 22, scope: !480)
!494 = !DILocation(line: 874, column: 37, scope: !480)
!495 = !DILocation(line: 874, column: 49, scope: !480)
!496 = !DILocation(line: 874, column: 52, scope: !480)
!497 = !DILocation(line: 862, column: 5, scope: !480)
!498 = !{i64 414292, i64 414314, i64 414329, i64 414361, i64 414394, i64 414413, i64 414453, i64 414481, i64 414500, i64 414515}
!499 = !DILocation(line: 876, column: 12, scope: !480)
!500 = !DILocation(line: 876, column: 5, scope: !480)
!501 = distinct !DISubprogram(name: "vatomicptr_await_neq_rlx", scope: !394, file: !394, line: 4358, type: !502, scopeLine: 4359, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!502 = !DISubroutineType(types: !503)
!503 = !{!5, !468, !5}
!504 = !DILocalVariable(name: "a", arg: 1, scope: !501, file: !394, line: 4358, type: !468)
!505 = !DILocation(line: 4358, column: 46, scope: !501)
!506 = !DILocalVariable(name: "c", arg: 2, scope: !501, file: !394, line: 4358, type: !5)
!507 = !DILocation(line: 4358, column: 55, scope: !501)
!508 = !DILocalVariable(name: "cur", scope: !501, file: !394, line: 4360, type: !5)
!509 = !DILocation(line: 4360, column: 11, scope: !501)
!510 = !DILocation(line: 4361, column: 5, scope: !501)
!511 = !DILocation(line: 4362, column: 9, scope: !512)
!512 = distinct !DILexicalBlock(scope: !501, file: !394, line: 4361, column: 60)
!513 = !{i64 2148170899}
!514 = distinct !{!514, !510, !515, !153}
!515 = !DILocation(line: 4363, column: 5, scope: !501)
!516 = !DILocation(line: 4364, column: 12, scope: !501)
!517 = !DILocation(line: 4364, column: 5, scope: !501)
!518 = distinct !DISubprogram(name: "vatomicptr_read_acq", scope: !287, file: !287, line: 201, type: !466, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!519 = !DILocalVariable(name: "a", arg: 1, scope: !518, file: !287, line: 201, type: !468)
!520 = !DILocation(line: 201, column: 41, scope: !518)
!521 = !DILocalVariable(name: "val", scope: !518, file: !287, line: 203, type: !5)
!522 = !DILocation(line: 203, column: 11, scope: !518)
!523 = !DILocation(line: 208, column: 19, scope: !518)
!524 = !DILocation(line: 208, column: 22, scope: !518)
!525 = !DILocation(line: 204, column: 5, scope: !518)
!526 = !{i64 395522, i64 395551}
!527 = !DILocation(line: 210, column: 12, scope: !518)
!528 = !DILocation(line: 210, column: 5, scope: !518)
!529 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !287, file: !287, line: 254, type: !337, scopeLine: 255, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !126)
!530 = !DILocalVariable(name: "a", arg: 1, scope: !529, file: !287, line: 254, type: !339)
!531 = !DILocation(line: 254, column: 34, scope: !529)
!532 = !DILocalVariable(name: "v", arg: 2, scope: !529, file: !287, line: 254, type: !27)
!533 = !DILocation(line: 254, column: 47, scope: !529)
!534 = !DILocation(line: 261, column: 19, scope: !529)
!535 = !DILocation(line: 261, column: 31, scope: !529)
!536 = !DILocation(line: 261, column: 34, scope: !529)
!537 = !DILocation(line: 256, column: 5, scope: !529)
!538 = !{i64 396952, i64 396974, i64 397001}
!539 = !DILocation(line: 263, column: 1, scope: !529)
