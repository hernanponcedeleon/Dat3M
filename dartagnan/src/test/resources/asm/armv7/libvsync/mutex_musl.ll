; ModuleID = '/opt/libvsync/verify/thread/mutex_musl.c'
source_filename = "/opt/libvsync/verify/thread/mutex_musl.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vmutex_t = type { %struct.vatomic32_s, %struct.vatomic32_s }
%struct.vatomic32_s = type { i32 }

@g_cs_x = internal global i32 0, align 4, !dbg !0
@g_cs_y = internal global i32 0, align 4, !dbg !54
@.str = private unnamed_addr constant [17 x i8] c"g_cs_x == g_cs_y\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [51 x i8] c"/opt/libvsync/test/include/test/boilerplate/lock.h\00", align 1, !dbg !21
@__PRETTY_FUNCTION__.check = private unnamed_addr constant [17 x i8] c"void check(void)\00", align 1, !dbg !26
@.str.2 = private unnamed_addr constant [22 x i8] c"g_cs_x == (3 + 0 + 0)\00", align 1, !dbg !30
@lock = dso_local global %struct.vmutex_t zeroinitializer, align 4, !dbg !35
@.str.3 = private unnamed_addr constant [18 x i8] c"futex_wait failed\00", align 1, !dbg !56
@.str.4 = private unnamed_addr constant [18 x i8] c"futex_wake failed\00", align 1, !dbg !62

; Function Attrs: noinline nounwind optnone
define dso_local void @init() #0 !dbg !72 {
  ret void, !dbg !75
}

; Function Attrs: noinline nounwind optnone
define dso_local void @post() #0 !dbg !76 {
  ret void, !dbg !77
}

; Function Attrs: noinline nounwind optnone
define dso_local void @fini() #0 !dbg !78 {
  ret void, !dbg !79
}

; Function Attrs: noinline nounwind optnone
define dso_local void @cs() #0 !dbg !80 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !81
  %2 = add i32 %1, 1, !dbg !81
  store i32 %2, ptr @g_cs_x, align 4, !dbg !81
  %3 = load i32, ptr @g_cs_y, align 4, !dbg !82
  %4 = add i32 %3, 1, !dbg !82
  store i32 %4, ptr @g_cs_y, align 4, !dbg !82
  ret void, !dbg !83
}

; Function Attrs: noinline nounwind optnone
define dso_local void @check() #0 !dbg !84 {
  %1 = load i32, ptr @g_cs_x, align 4, !dbg !85
  %2 = load i32, ptr @g_cs_y, align 4, !dbg !85
  %3 = icmp eq i32 %1, %2, !dbg !85
  br i1 %3, label %4, label %5, !dbg !88

4:                                                ; preds = %0
  br label %6, !dbg !88

5:                                                ; preds = %0
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 117, ptr noundef @__PRETTY_FUNCTION__.check) #7, !dbg !85
  unreachable, !dbg !85

6:                                                ; preds = %4
  %7 = load i32, ptr @g_cs_x, align 4, !dbg !89
  %8 = icmp eq i32 %7, 3, !dbg !89
  br i1 %8, label %9, label %10, !dbg !92

9:                                                ; preds = %6
  br label %11, !dbg !92

10:                                               ; preds = %6
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 118, ptr noundef @__PRETTY_FUNCTION__.check) #7, !dbg !89
  unreachable, !dbg !89

11:                                               ; preds = %9
  ret void, !dbg !93
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !94 {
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
  %13 = call i32 @pthread_create(ptr noundef %10, ptr noundef null, ptr noundef @run, ptr noundef %12) #8, !dbg !120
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
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !217, !DIExpression(), !218)
  br label %3, !dbg !219

3:                                                ; preds = %1
  br label %4, !dbg !220

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !222
  br label %6, !dbg !222

6:                                                ; preds = %4
  br label %7, !dbg !224

7:                                                ; preds = %6
  br label %8, !dbg !222

8:                                                ; preds = %7
  br label %9, !dbg !220

9:                                                ; preds = %8
  call void @vmutex_acquire(ptr noundef @lock), !dbg !226
  ret void, !dbg !227
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_acquire(ptr noundef %0) #0 !dbg !228 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !232, !DIExpression(), !233)
  %4 = load ptr, ptr %2, align 4, !dbg !234
  %5 = getelementptr inbounds %struct.vmutex_t, ptr %4, i32 0, i32 0, !dbg !236
  %6 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %5, i32 noundef 0, i32 noundef 1), !dbg !237
  %7 = icmp eq i32 %6, 0, !dbg !238
  br i1 %7, label %8, label %9, !dbg !239

8:                                                ; preds = %1
  br label %47, !dbg !240

9:                                                ; preds = %1
  call void @vatomic_fence_rlx(), !dbg !242
    #dbg_declare(ptr %3, !243, !DIExpression(), !248)
  store i32 100, ptr %3, align 4, !dbg !248
  br label %10, !dbg !249

10:                                               ; preds = %27, %9
  %11 = load i32, ptr %3, align 4, !dbg !250
  %12 = add nsw i32 %11, -1, !dbg !250
  store i32 %12, ptr %3, align 4, !dbg !250
  %13 = icmp ne i32 %11, 0, !dbg !250
  br i1 %13, label %14, label %25, !dbg !251

14:                                               ; preds = %10
  %15 = load ptr, ptr %2, align 4, !dbg !252
  %16 = getelementptr inbounds %struct.vmutex_t, ptr %15, i32 0, i32 0, !dbg !253
  %17 = call i32 @vatomic32_read_rlx(ptr noundef %16), !dbg !254
  %18 = icmp ne i32 %17, 0, !dbg !254
  br i1 %18, label %19, label %25, !dbg !255

19:                                               ; preds = %14
  %20 = load ptr, ptr %2, align 4, !dbg !256
  %21 = getelementptr inbounds %struct.vmutex_t, ptr %20, i32 0, i32 1, !dbg !257
  %22 = call i32 @vatomic32_read_rlx(ptr noundef %21), !dbg !258
  %23 = icmp ne i32 %22, 0, !dbg !259
  %24 = xor i1 %23, true, !dbg !259
  br label %25

25:                                               ; preds = %19, %14, %10
  %26 = phi i1 [ false, %14 ], [ false, %10 ], [ %24, %19 ], !dbg !260
  br i1 %26, label %27, label %28, !dbg !249

27:                                               ; preds = %25
  call void asm sideeffect "yield", "~{memory}"() #8, !dbg !261, !srcloc !263
  br label %10, !dbg !249, !llvm.loop !264

28:                                               ; preds = %25
  br label %29, !dbg !266

29:                                               ; preds = %42, %28
  %30 = load ptr, ptr %2, align 4, !dbg !267
  %31 = getelementptr inbounds %struct.vmutex_t, ptr %30, i32 0, i32 0, !dbg !268
  %32 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %31, i32 noundef 0, i32 noundef 1), !dbg !269
  %33 = icmp ne i32 %32, 0, !dbg !270
  br i1 %33, label %34, label %47, !dbg !266

34:                                               ; preds = %29
  call void @vatomic_fence_rlx(), !dbg !271
  %35 = load ptr, ptr %2, align 4, !dbg !273
  %36 = getelementptr inbounds %struct.vmutex_t, ptr %35, i32 0, i32 1, !dbg !274
  call void @vatomic32_inc_rlx(ptr noundef %36), !dbg !275
  %37 = load ptr, ptr %2, align 4, !dbg !276
  %38 = getelementptr inbounds %struct.vmutex_t, ptr %37, i32 0, i32 0, !dbg !278
  %39 = call i32 @vatomic32_cmpxchg_rlx(ptr noundef %38, i32 noundef 1, i32 noundef 2), !dbg !279
  %40 = icmp ne i32 %39, 1, !dbg !280
  br i1 %40, label %41, label %42, !dbg !281

41:                                               ; preds = %34
  call void @vatomic_fence_rlx(), !dbg !282
  br label %42, !dbg !284

42:                                               ; preds = %41, %34
  %43 = load ptr, ptr %2, align 4, !dbg !285
  %44 = getelementptr inbounds %struct.vmutex_t, ptr %43, i32 0, i32 0, !dbg !286
  call void @vfutex_wait(ptr noundef %44, i32 noundef 2), !dbg !287
  %45 = load ptr, ptr %2, align 4, !dbg !288
  %46 = getelementptr inbounds %struct.vmutex_t, ptr %45, i32 0, i32 1, !dbg !289
  call void @vatomic32_dec_rlx(ptr noundef %46), !dbg !290
  br label %29, !dbg !266, !llvm.loop !291

47:                                               ; preds = %8, %29
  ret void, !dbg !293
}

; Function Attrs: noinline nounwind optnone
define dso_local void @release(i32 noundef %0) #0 !dbg !294 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !295, !DIExpression(), !296)
  br label %3, !dbg !297

3:                                                ; preds = %1
  br label %4, !dbg !298

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !300
  br label %6, !dbg !300

6:                                                ; preds = %4
  br label %7, !dbg !302

7:                                                ; preds = %6
  br label %8, !dbg !300

8:                                                ; preds = %7
  br label %9, !dbg !298

9:                                                ; preds = %8
  call void @vmutex_release(ptr noundef @lock), !dbg !304
  ret void, !dbg !305
}

; Function Attrs: noinline nounwind optnone
define internal void @vmutex_release(ptr noundef %0) #0 !dbg !306 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !307, !DIExpression(), !308)
    #dbg_declare(ptr %3, !309, !DIExpression(), !310)
  %4 = load ptr, ptr %2, align 4, !dbg !311
  %5 = getelementptr inbounds %struct.vmutex_t, ptr %4, i32 0, i32 0, !dbg !312
  %6 = call i32 @vatomic32_xchg_rel(ptr noundef %5, i32 noundef 0), !dbg !313
  store i32 %6, ptr %3, align 4, !dbg !310
  %7 = load ptr, ptr %2, align 4, !dbg !314
  %8 = getelementptr inbounds %struct.vmutex_t, ptr %7, i32 0, i32 1, !dbg !316
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !317
  %10 = icmp ugt i32 %9, 0, !dbg !318
  br i1 %10, label %14, label %11, !dbg !319

11:                                               ; preds = %1
  %12 = load i32, ptr %3, align 4, !dbg !320
  %13 = icmp ne i32 %12, 1, !dbg !321
  br i1 %13, label %14, label %17, !dbg !322

14:                                               ; preds = %11, %1
  %15 = load ptr, ptr %2, align 4, !dbg !323
  %16 = getelementptr inbounds %struct.vmutex_t, ptr %15, i32 0, i32 0, !dbg !325
  call void @vfutex_wake(ptr noundef %16, i32 noundef 1), !dbg !326
  br label %17, !dbg !327

17:                                               ; preds = %14, %11
  ret void, !dbg !328
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !329 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !334, !DIExpression(), !335)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !336, !DIExpression(), !337)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !338, !DIExpression(), !339)
    #dbg_declare(ptr %7, !340, !DIExpression(), !341)
    #dbg_declare(ptr %8, !342, !DIExpression(), !343)
  %9 = load i32, ptr %6, align 4, !dbg !344
  %10 = load i32, ptr %5, align 4, !dbg !345
  %11 = load ptr, ptr %4, align 4, !dbg !346
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !347
  %13 = call { i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0Admb ish \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #8, !dbg !348, !srcloc !349
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !348
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !348
  store i32 %14, ptr %7, align 4, !dbg !348
  store i32 %15, ptr %8, align 4, !dbg !348
  %16 = load i32, ptr %7, align 4, !dbg !350
  ret i32 %16, !dbg !351
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic_fence_rlx() #0 !dbg !352 {
  call void asm sideeffect "", "~{memory}"() #8, !dbg !353, !srcloc !354
  ret void, !dbg !355
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !356 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !361, !DIExpression(), !362)
    #dbg_declare(ptr %3, !363, !DIExpression(), !364)
  %4 = load ptr, ptr %2, align 4, !dbg !365
  %5 = getelementptr inbounds %struct.vatomic32_s, ptr %4, i32 0, i32 0, !dbg !366
  %6 = call i32 asm sideeffect "ldr $0, $1 \0A\0A", "=&r,*Q,~{memory}"(ptr elementtype(i32) %5) #8, !dbg !367, !srcloc !368
  store i32 %6, ptr %3, align 4, !dbg !367
  %7 = load i32, ptr %3, align 4, !dbg !369
  ret i32 %7, !dbg !370
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rlx(ptr noundef %0) #0 !dbg !371 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !375, !DIExpression(), !376)
  %3 = load ptr, ptr %2, align 4, !dbg !377
  %4 = call i32 @vatomic32_get_inc_rlx(ptr noundef %3), !dbg !378
  ret void, !dbg !379
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_rlx(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !380 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !381, !DIExpression(), !382)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !383, !DIExpression(), !384)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !385, !DIExpression(), !386)
    #dbg_declare(ptr %7, !387, !DIExpression(), !388)
    #dbg_declare(ptr %8, !389, !DIExpression(), !390)
  %9 = load i32, ptr %6, align 4, !dbg !391
  %10 = load i32, ptr %5, align 4, !dbg !392
  %11 = load ptr, ptr %4, align 4, !dbg !393
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !394
  %13 = call { i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Acmp $0, $3\0Abne 2f\0Astrex $1, $2, $4\0Acmp $1, #0 \0Abne 1b\0A2:\0A \0A", "=&r,=&r,r,r,*Q,~{memory},~{cc}"(i32 %9, i32 %10, ptr elementtype(i32) %12) #8, !dbg !395, !srcloc !396
  %14 = extractvalue { i32, i32 } %13, 0, !dbg !395
  %15 = extractvalue { i32, i32 } %13, 1, !dbg !395
  store i32 %14, ptr %7, align 4, !dbg !395
  store i32 %15, ptr %8, align 4, !dbg !395
  %16 = load i32, ptr %7, align 4, !dbg !397
  ret i32 %16, !dbg !398
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wait(ptr noundef %0, i32 noundef %1) #0 !dbg !399 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !402, !DIExpression(), !403)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !404, !DIExpression(), !405)
    #dbg_declare(ptr %5, !406, !DIExpression(), !408)
  store i32 0, ptr %5, align 4, !dbg !408
  %6 = load ptr, ptr %3, align 4, !dbg !409
  %7 = load i32, ptr %4, align 4, !dbg !410
  %8 = call i32 @_vfutex_call(ptr noundef %6, i32 noundef 0, i32 noundef %7), !dbg !411
  store i32 %8, ptr %5, align 4, !dbg !412
  %9 = load i32, ptr %5, align 4, !dbg !413
  %10 = icmp eq i32 %9, -1, !dbg !415
  br i1 %10, label %11, label %16, !dbg !416

11:                                               ; preds = %2
  %12 = call ptr @__errno_location() #9, !dbg !417
  %13 = load i32, ptr %12, align 4, !dbg !417
  %14 = icmp eq i32 %13, 11, !dbg !418
  br i1 %14, label %15, label %16, !dbg !419

15:                                               ; preds = %11
  br label %24, !dbg !420

16:                                               ; preds = %11, %2
  %17 = load i32, ptr %5, align 4, !dbg !422
  %18 = icmp eq i32 %17, -1, !dbg !424
  br i1 %18, label %19, label %24, !dbg !425

19:                                               ; preds = %16
  %20 = call ptr @__errno_location() #9, !dbg !426
  %21 = load i32, ptr %20, align 4, !dbg !426
  %22 = icmp ne i32 %21, 11, !dbg !427
  br i1 %22, label %23, label %24, !dbg !428

23:                                               ; preds = %19
  call void @perror(ptr noundef @.str.3) #10, !dbg !429
  call void @exit(i32 noundef 1) #11, !dbg !431
  unreachable, !dbg !431

24:                                               ; preds = %15, %19, %16
  ret void, !dbg !432
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_dec_rlx(ptr noundef %0) #0 !dbg !433 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !434, !DIExpression(), !435)
  %3 = load ptr, ptr %2, align 4, !dbg !436
  %4 = call i32 @vatomic32_get_dec_rlx(ptr noundef %3), !dbg !437
  ret void, !dbg !438
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rlx(ptr noundef %0) #0 !dbg !439 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !442, !DIExpression(), !443)
  %3 = load ptr, ptr %2, align 4, !dbg !444
  %4 = call i32 @vatomic32_get_add_rlx(ptr noundef %3, i32 noundef 1), !dbg !445
  ret i32 %4, !dbg !446
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !447 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !450, !DIExpression(), !451)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !452, !DIExpression(), !453)
    #dbg_declare(ptr %5, !454, !DIExpression(), !455)
    #dbg_declare(ptr %6, !456, !DIExpression(), !457)
    #dbg_declare(ptr %7, !458, !DIExpression(), !459)
  %8 = load i32, ptr %4, align 4, !dbg !460
  %9 = load ptr, ptr %3, align 4, !dbg !461
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0, !dbg !462
  %11 = call { i32, i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Aadd $1, $0, $3\0Astrex $2, $1, $4\0Acmp $2, #0\0Abne 1b\0A \0A", "=&r,=&r,=&r,r,*Q,~{memory},~{cc}"(i32 %8, ptr elementtype(i32) %10) #8, !dbg !463, !srcloc !464
  %12 = extractvalue { i32, i32, i32 } %11, 0, !dbg !463
  %13 = extractvalue { i32, i32, i32 } %11, 1, !dbg !463
  %14 = extractvalue { i32, i32, i32 } %11, 2, !dbg !463
  store i32 %12, ptr %5, align 4, !dbg !463
  store i32 %13, ptr %6, align 4, !dbg !463
  store i32 %14, ptr %7, align 4, !dbg !463
  %15 = load i32, ptr %5, align 4, !dbg !465
  ret i32 %15, !dbg !466
}

; Function Attrs: noinline nounwind optnone
define internal i32 @_vfutex_call(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !467 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !470, !DIExpression(), !471)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !472, !DIExpression(), !473)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !474, !DIExpression(), !475)
  %7 = load ptr, ptr %4, align 4, !dbg !476
  %8 = load i32, ptr %5, align 4, !dbg !477
  %9 = load i32, ptr %6, align 4, !dbg !478
  %10 = call i32 (i32, ...) @syscall(i32 noundef 240, ptr noundef %7, i32 noundef %8, i32 noundef %9, ptr noundef null, ptr noundef null, i32 noundef 0) #8, !dbg !479
  ret i32 %10, !dbg !480
}

; Function Attrs: nounwind willreturn memory(none)
declare ptr @__errno_location() #4

; Function Attrs: cold
declare void @perror(ptr noundef) #5

; Function Attrs: noreturn nounwind
declare void @exit(i32 noundef) #6

; Function Attrs: nounwind
declare i32 @syscall(i32 noundef, ...) #2

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_dec_rlx(ptr noundef %0) #0 !dbg !481 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !482, !DIExpression(), !483)
  %3 = load ptr, ptr %2, align 4, !dbg !484
  %4 = call i32 @vatomic32_get_sub_rlx(ptr noundef %3, i32 noundef 1), !dbg !485
  ret i32 %4, !dbg !486
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_sub_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !487 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !488, !DIExpression(), !489)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !490, !DIExpression(), !491)
    #dbg_declare(ptr %5, !492, !DIExpression(), !493)
    #dbg_declare(ptr %6, !494, !DIExpression(), !495)
    #dbg_declare(ptr %7, !496, !DIExpression(), !497)
  %8 = load i32, ptr %4, align 4, !dbg !498
  %9 = load ptr, ptr %3, align 4, !dbg !499
  %10 = getelementptr inbounds %struct.vatomic32_s, ptr %9, i32 0, i32 0, !dbg !500
  %11 = call { i32, i32, i32 } asm sideeffect " \0A1:\0Aldrex $0, $4\0Asub $1, $0, $3\0Astrex $2, $1, $4\0Acmp $2, #0\0Abne 1b\0A \0A", "=&r,=&r,=&r,r,*Q,~{memory},~{cc}"(i32 %8, ptr elementtype(i32) %10) #8, !dbg !501, !srcloc !502
  %12 = extractvalue { i32, i32, i32 } %11, 0, !dbg !501
  %13 = extractvalue { i32, i32, i32 } %11, 1, !dbg !501
  %14 = extractvalue { i32, i32, i32 } %11, 2, !dbg !501
  store i32 %12, ptr %5, align 4, !dbg !501
  store i32 %13, ptr %6, align 4, !dbg !501
  store i32 %14, ptr %7, align 4, !dbg !501
  %15 = load i32, ptr %5, align 4, !dbg !503
  ret i32 %15, !dbg !504
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_xchg_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !505 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !506, !DIExpression(), !507)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !508, !DIExpression(), !509)
    #dbg_declare(ptr %5, !510, !DIExpression(), !511)
    #dbg_declare(ptr %6, !512, !DIExpression(), !513)
  %7 = load i32, ptr %4, align 4, !dbg !514
  %8 = load ptr, ptr %3, align 4, !dbg !515
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !516
  %10 = call { i32, i32 } asm sideeffect "dmb ish \0A1:\0Aldrex $0, $3\0Astrex $1, $2, $3\0Acmp $1, #0 \0Abne 1b\0A \0A", "=&r,=&r,r,*Q,~{memory},~{cc}"(i32 %7, ptr elementtype(i32) %9) #8, !dbg !517, !srcloc !518
  %11 = extractvalue { i32, i32 } %10, 0, !dbg !517
  %12 = extractvalue { i32, i32 } %10, 1, !dbg !517
  store i32 %11, ptr %5, align 4, !dbg !517
  store i32 %12, ptr %6, align 4, !dbg !517
  %13 = load i32, ptr %5, align 4, !dbg !519
  ret i32 %13, !dbg !520
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wake(ptr noundef %0, i32 noundef %1) #0 !dbg !521 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !522, !DIExpression(), !523)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !524, !DIExpression(), !525)
    #dbg_declare(ptr %5, !526, !DIExpression(), !527)
  store i32 0, ptr %5, align 4, !dbg !527
  %6 = load ptr, ptr %3, align 4, !dbg !528
  %7 = load i32, ptr %4, align 4, !dbg !529
  %8 = call i32 @_vfutex_call(ptr noundef %6, i32 noundef 1, i32 noundef %7), !dbg !530
  store i32 %8, ptr %5, align 4, !dbg !531
  %9 = load i32, ptr %5, align 4, !dbg !532
  %10 = icmp eq i32 %9, -1, !dbg !534
  br i1 %10, label %11, label %12, !dbg !535

11:                                               ; preds = %2
  call void @perror(ptr noundef @.str.4) #10, !dbg !536
  call void @exit(i32 noundef 1) #11, !dbg !538
  unreachable, !dbg !538

12:                                               ; preds = %2
  ret void, !dbg !539
}

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { nounwind willreturn memory(none) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #5 = { cold "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #6 = { noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #7 = { cold noreturn nounwind }
attributes #8 = { nounwind }
attributes #9 = { nounwind willreturn memory(none) }
attributes #10 = { cold }
attributes #11 = { noreturn nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!64, !65, !66, !67, !68, !69, !70}
!llvm.ident = !{!71}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_cs_x", scope: !2, file: !16, line: 105, type: !48, isLocal: true, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !13, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/verify/thread/mutex_musl.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "66c5005b48db13db1039e73f8f6a0aa0")
!4 = !{!5, !6, !11, !12}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!6 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !7, line: 45, baseType: !8)
!7 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!8 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !9, line: 85, baseType: !10)
!9 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!10 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!11 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !12, size: 32)
!12 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!13 = !{!14, !21, !26, !30, !35, !0, !54, !56, !62}
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !16, line: 117, type: !17, isLocal: true, isDefinition: true)
!16 = !DIFile(filename: "libvsync/test/include/test/boilerplate/lock.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "626073edf362a45241492ee04d206b12")
!17 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 136, elements: !19)
!18 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!19 = !{!20}
!20 = !DISubrange(count: 17)
!21 = !DIGlobalVariableExpression(var: !22, expr: !DIExpression())
!22 = distinct !DIGlobalVariable(scope: null, file: !16, line: 117, type: !23, isLocal: true, isDefinition: true)
!23 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 408, elements: !24)
!24 = !{!25}
!25 = !DISubrange(count: 51)
!26 = !DIGlobalVariableExpression(var: !27, expr: !DIExpression())
!27 = distinct !DIGlobalVariable(scope: null, file: !16, line: 117, type: !28, isLocal: true, isDefinition: true)
!28 = !DICompositeType(tag: DW_TAG_array_type, baseType: !29, size: 136, elements: !19)
!29 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !18)
!30 = !DIGlobalVariableExpression(var: !31, expr: !DIExpression())
!31 = distinct !DIGlobalVariable(scope: null, file: !16, line: 118, type: !32, isLocal: true, isDefinition: true)
!32 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 176, elements: !33)
!33 = !{!34}
!34 = !DISubrange(count: 22)
!35 = !DIGlobalVariableExpression(var: !36, expr: !DIExpression())
!36 = distinct !DIGlobalVariable(name: "lock", scope: !2, file: !37, line: 15, type: !38, isLocal: false, isDefinition: true)
!37 = !DIFile(filename: "libvsync/verify/thread/mutex_musl.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "66c5005b48db13db1039e73f8f6a0aa0")
!38 = !DIDerivedType(tag: DW_TAG_typedef, name: "vmutex_t", file: !39, line: 46, baseType: !40)
!39 = !DIFile(filename: "libvsync/include/vsync/thread/mutex/musl.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "86515bc023008dcec5141b0fa5ca326e")
!40 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !39, line: 43, size: 64, elements: !41)
!41 = !{!42, !53}
!42 = !DIDerivedType(tag: DW_TAG_member, name: "lock", scope: !40, file: !39, line: 44, baseType: !43, size: 32, align: 32)
!43 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !44, line: 35, baseType: !45)
!44 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!45 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !44, line: 33, size: 32, align: 32, elements: !46)
!46 = !{!47}
!47 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !45, file: !44, line: 34, baseType: !48, size: 32)
!48 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !7, line: 43, baseType: !49)
!49 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !50, line: 26, baseType: !51)
!50 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!51 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !52, line: 42, baseType: !10)
!52 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!53 = !DIDerivedType(tag: DW_TAG_member, name: "waiters", scope: !40, file: !39, line: 45, baseType: !43, size: 32, align: 32, offset: 32)
!54 = !DIGlobalVariableExpression(var: !55, expr: !DIExpression())
!55 = distinct !DIGlobalVariable(name: "g_cs_y", scope: !2, file: !16, line: 106, type: !48, isLocal: true, isDefinition: true)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !58, line: 63, type: !59, isLocal: true, isDefinition: true)
!58 = !DIFile(filename: "libvsync/include/vsync/thread/internal/futex.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "2645bce9ef3727b31a9bbd7f439ca28b")
!59 = !DICompositeType(tag: DW_TAG_array_type, baseType: !18, size: 144, elements: !60)
!60 = !{!61}
!61 = !DISubrange(count: 18)
!62 = !DIGlobalVariableExpression(var: !63, expr: !DIExpression())
!63 = distinct !DIGlobalVariable(scope: null, file: !58, line: 74, type: !59, isLocal: true, isDefinition: true)
!64 = !{i32 7, !"Dwarf Version", i32 5}
!65 = !{i32 2, !"Debug Info Version", i32 3}
!66 = !{i32 1, !"wchar_size", i32 4}
!67 = !{i32 1, !"min_enum_size", i32 4}
!68 = !{i32 8, !"PIC Level", i32 2}
!69 = !{i32 7, !"PIE Level", i32 2}
!70 = !{i32 7, !"frame-pointer", i32 2}
!71 = !{!"Debian clang version 19.1.7 (3+b1)"}
!72 = distinct !DISubprogram(name: "init", scope: !16, file: !16, line: 73, type: !73, scopeLine: 74, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!73 = !DISubroutineType(types: !74)
!74 = !{null}
!75 = !DILocation(line: 75, column: 1, scope: !72)
!76 = distinct !DISubprogram(name: "post", scope: !16, file: !16, line: 82, type: !73, scopeLine: 83, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!77 = !DILocation(line: 84, column: 1, scope: !76)
!78 = distinct !DISubprogram(name: "fini", scope: !16, file: !16, line: 91, type: !73, scopeLine: 92, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!79 = !DILocation(line: 93, column: 1, scope: !78)
!80 = distinct !DISubprogram(name: "cs", scope: !16, file: !16, line: 109, type: !73, scopeLine: 110, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!81 = !DILocation(line: 111, column: 11, scope: !80)
!82 = !DILocation(line: 112, column: 11, scope: !80)
!83 = !DILocation(line: 113, column: 1, scope: !80)
!84 = distinct !DISubprogram(name: "check", scope: !16, file: !16, line: 115, type: !73, scopeLine: 116, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!85 = !DILocation(line: 117, column: 5, scope: !86)
!86 = distinct !DILexicalBlock(scope: !87, file: !16, line: 117, column: 5)
!87 = distinct !DILexicalBlock(scope: !84, file: !16, line: 117, column: 5)
!88 = !DILocation(line: 117, column: 5, scope: !87)
!89 = !DILocation(line: 118, column: 5, scope: !90)
!90 = distinct !DILexicalBlock(scope: !91, file: !16, line: 118, column: 5)
!91 = distinct !DILexicalBlock(scope: !84, file: !16, line: 118, column: 5)
!92 = !DILocation(line: 118, column: 5, scope: !91)
!93 = !DILocation(line: 119, column: 1, scope: !84)
!94 = distinct !DISubprogram(name: "main", scope: !16, file: !16, line: 145, type: !95, scopeLine: 146, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!95 = !DISubroutineType(types: !96)
!96 = !{!12}
!97 = !{}
!98 = !DILocalVariable(name: "t", scope: !94, file: !16, line: 147, type: !99)
!99 = !DICompositeType(tag: DW_TAG_array_type, baseType: !100, size: 96, elements: !103)
!100 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !101, line: 27, baseType: !102)
!101 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!102 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!103 = !{!104}
!104 = !DISubrange(count: 3)
!105 = !DILocation(line: 147, column: 15, scope: !94)
!106 = !DILocation(line: 154, column: 5, scope: !94)
!107 = !DILocalVariable(name: "i", scope: !108, file: !16, line: 156, type: !6)
!108 = distinct !DILexicalBlock(scope: !94, file: !16, line: 156, column: 5)
!109 = !DILocation(line: 156, column: 21, scope: !108)
!110 = !DILocation(line: 156, column: 10, scope: !108)
!111 = !DILocation(line: 156, column: 28, scope: !112)
!112 = distinct !DILexicalBlock(scope: !108, file: !16, line: 156, column: 5)
!113 = !DILocation(line: 156, column: 30, scope: !112)
!114 = !DILocation(line: 156, column: 5, scope: !108)
!115 = !DILocation(line: 157, column: 33, scope: !116)
!116 = distinct !DILexicalBlock(scope: !112, file: !16, line: 156, column: 47)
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
!127 = !DILocation(line: 160, column: 5, scope: !94)
!128 = !DILocalVariable(name: "i", scope: !129, file: !16, line: 162, type: !6)
!129 = distinct !DILexicalBlock(scope: !94, file: !16, line: 162, column: 5)
!130 = !DILocation(line: 162, column: 21, scope: !129)
!131 = !DILocation(line: 162, column: 10, scope: !129)
!132 = !DILocation(line: 162, column: 28, scope: !133)
!133 = distinct !DILexicalBlock(scope: !129, file: !16, line: 162, column: 5)
!134 = !DILocation(line: 162, column: 30, scope: !133)
!135 = !DILocation(line: 162, column: 5, scope: !129)
!136 = !DILocation(line: 163, column: 30, scope: !137)
!137 = distinct !DILexicalBlock(scope: !133, file: !16, line: 162, column: 47)
!138 = !DILocation(line: 163, column: 28, scope: !137)
!139 = !DILocation(line: 163, column: 15, scope: !137)
!140 = !DILocation(line: 164, column: 5, scope: !137)
!141 = !DILocation(line: 162, column: 43, scope: !133)
!142 = !DILocation(line: 162, column: 5, scope: !133)
!143 = distinct !{!143, !135, !144, !126}
!144 = !DILocation(line: 164, column: 5, scope: !129)
!145 = !DILocation(line: 171, column: 5, scope: !94)
!146 = !DILocation(line: 172, column: 5, scope: !94)
!147 = !DILocation(line: 174, column: 5, scope: !94)
!148 = distinct !DISubprogram(name: "run", scope: !16, file: !16, line: 123, type: !149, scopeLine: 124, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!149 = !DISubroutineType(types: !150)
!150 = !{!5, !5}
!151 = !DILocalVariable(name: "arg", arg: 1, scope: !148, file: !16, line: 123, type: !5)
!152 = !DILocation(line: 123, column: 11, scope: !148)
!153 = !DILocalVariable(name: "tid", scope: !148, file: !16, line: 125, type: !48)
!154 = !DILocation(line: 125, column: 15, scope: !148)
!155 = !DILocation(line: 125, column: 33, scope: !148)
!156 = !DILocation(line: 125, column: 21, scope: !148)
!157 = !DILocalVariable(name: "i", scope: !158, file: !16, line: 129, type: !12)
!158 = distinct !DILexicalBlock(scope: !148, file: !16, line: 129, column: 5)
!159 = !DILocation(line: 129, column: 14, scope: !158)
!160 = !DILocation(line: 129, column: 10, scope: !158)
!161 = !DILocation(line: 129, column: 21, scope: !162)
!162 = distinct !DILexicalBlock(scope: !158, file: !16, line: 129, column: 5)
!163 = !DILocation(line: 129, column: 23, scope: !162)
!164 = !DILocation(line: 129, column: 28, scope: !162)
!165 = !DILocation(line: 129, column: 31, scope: !162)
!166 = !DILocation(line: 0, scope: !162)
!167 = !DILocation(line: 129, column: 5, scope: !158)
!168 = !DILocalVariable(name: "j", scope: !169, file: !16, line: 133, type: !12)
!169 = distinct !DILexicalBlock(scope: !170, file: !16, line: 133, column: 9)
!170 = distinct !DILexicalBlock(scope: !162, file: !16, line: 129, column: 63)
!171 = !DILocation(line: 133, column: 18, scope: !169)
!172 = !DILocation(line: 133, column: 14, scope: !169)
!173 = !DILocation(line: 133, column: 25, scope: !174)
!174 = distinct !DILexicalBlock(scope: !169, file: !16, line: 133, column: 9)
!175 = !DILocation(line: 133, column: 27, scope: !174)
!176 = !DILocation(line: 133, column: 32, scope: !174)
!177 = !DILocation(line: 133, column: 35, scope: !174)
!178 = !DILocation(line: 0, scope: !174)
!179 = !DILocation(line: 133, column: 9, scope: !169)
!180 = !DILocation(line: 134, column: 21, scope: !181)
!181 = distinct !DILexicalBlock(scope: !174, file: !16, line: 133, column: 67)
!182 = !DILocation(line: 134, column: 13, scope: !181)
!183 = !DILocation(line: 135, column: 13, scope: !181)
!184 = !DILocation(line: 136, column: 9, scope: !181)
!185 = !DILocation(line: 133, column: 63, scope: !174)
!186 = !DILocation(line: 133, column: 9, scope: !174)
!187 = distinct !{!187, !179, !188, !126}
!188 = !DILocation(line: 136, column: 9, scope: !169)
!189 = !DILocalVariable(name: "j", scope: !190, file: !16, line: 137, type: !12)
!190 = distinct !DILexicalBlock(scope: !170, file: !16, line: 137, column: 9)
!191 = !DILocation(line: 137, column: 18, scope: !190)
!192 = !DILocation(line: 137, column: 14, scope: !190)
!193 = !DILocation(line: 137, column: 25, scope: !194)
!194 = distinct !DILexicalBlock(scope: !190, file: !16, line: 137, column: 9)
!195 = !DILocation(line: 137, column: 27, scope: !194)
!196 = !DILocation(line: 137, column: 32, scope: !194)
!197 = !DILocation(line: 137, column: 35, scope: !194)
!198 = !DILocation(line: 0, scope: !194)
!199 = !DILocation(line: 137, column: 9, scope: !190)
!200 = !DILocation(line: 138, column: 21, scope: !201)
!201 = distinct !DILexicalBlock(scope: !194, file: !16, line: 137, column: 67)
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
!214 = distinct !DISubprogram(name: "acquire", scope: !37, file: !37, line: 18, type: !215, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!215 = !DISubroutineType(types: !216)
!216 = !{null, !48}
!217 = !DILocalVariable(name: "tid", arg: 1, scope: !214, file: !37, line: 18, type: !48)
!218 = !DILocation(line: 18, column: 19, scope: !214)
!219 = !DILocation(line: 20, column: 5, scope: !214)
!220 = !DILocation(line: 20, column: 5, scope: !221)
!221 = distinct !DILexicalBlock(scope: !214, file: !37, line: 20, column: 5)
!222 = !DILocation(line: 20, column: 5, scope: !223)
!223 = distinct !DILexicalBlock(scope: !221, file: !37, line: 20, column: 5)
!224 = !DILocation(line: 20, column: 5, scope: !225)
!225 = distinct !DILexicalBlock(scope: !223, file: !37, line: 20, column: 5)
!226 = !DILocation(line: 21, column: 5, scope: !214)
!227 = !DILocation(line: 22, column: 1, scope: !214)
!228 = distinct !DISubprogram(name: "vmutex_acquire", scope: !39, file: !39, line: 65, type: !229, scopeLine: 66, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!229 = !DISubroutineType(types: !230)
!230 = !{null, !231}
!231 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !38, size: 32)
!232 = !DILocalVariable(name: "m", arg: 1, scope: !228, file: !39, line: 65, type: !231)
!233 = !DILocation(line: 65, column: 26, scope: !228)
!234 = !DILocation(line: 67, column: 32, scope: !235)
!235 = distinct !DILexicalBlock(scope: !228, file: !39, line: 67, column: 9)
!236 = !DILocation(line: 67, column: 35, scope: !235)
!237 = !DILocation(line: 67, column: 9, scope: !235)
!238 = !DILocation(line: 67, column: 49, scope: !235)
!239 = !DILocation(line: 67, column: 9, scope: !228)
!240 = !DILocation(line: 68, column: 9, scope: !241)
!241 = distinct !DILexicalBlock(scope: !235, file: !39, line: 67, column: 56)
!242 = !DILocation(line: 70, column: 5, scope: !228)
!243 = !DILocalVariable(name: "spin", scope: !228, file: !39, line: 73, type: !244)
!244 = !DIDerivedType(tag: DW_TAG_typedef, name: "vint32_t", file: !7, line: 48, baseType: !245)
!245 = !DIDerivedType(tag: DW_TAG_typedef, name: "int32_t", file: !246, line: 26, baseType: !247)
!246 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-intn.h", directory: "", checksumkind: CSK_MD5, checksum: "d8f6972fff852003b8782e6edd3802e7")
!247 = !DIDerivedType(tag: DW_TAG_typedef, name: "__int32_t", file: !52, line: 41, baseType: !12)
!248 = !DILocation(line: 73, column: 14, scope: !228)
!249 = !DILocation(line: 74, column: 5, scope: !228)
!250 = !DILocation(line: 74, column: 16, scope: !228)
!251 = !DILocation(line: 74, column: 19, scope: !228)
!252 = !DILocation(line: 74, column: 42, scope: !228)
!253 = !DILocation(line: 74, column: 45, scope: !228)
!254 = !DILocation(line: 74, column: 22, scope: !228)
!255 = !DILocation(line: 74, column: 51, scope: !228)
!256 = !DILocation(line: 75, column: 33, scope: !228)
!257 = !DILocation(line: 75, column: 36, scope: !228)
!258 = !DILocation(line: 75, column: 13, scope: !228)
!259 = !DILocation(line: 75, column: 12, scope: !228)
!260 = !DILocation(line: 0, scope: !228)
!261 = !DILocation(line: 76, column: 9, scope: !262)
!262 = distinct !DILexicalBlock(scope: !228, file: !39, line: 75, column: 46)
!263 = !{i64 2148860106}
!264 = distinct !{!264, !249, !265, !126}
!265 = !DILocation(line: 77, column: 5, scope: !228)
!266 = !DILocation(line: 80, column: 5, scope: !228)
!267 = !DILocation(line: 80, column: 35, scope: !228)
!268 = !DILocation(line: 80, column: 38, scope: !228)
!269 = !DILocation(line: 80, column: 12, scope: !228)
!270 = !DILocation(line: 80, column: 52, scope: !228)
!271 = !DILocation(line: 81, column: 9, scope: !272)
!272 = distinct !DILexicalBlock(scope: !228, file: !39, line: 80, column: 59)
!273 = !DILocation(line: 82, column: 28, scope: !272)
!274 = !DILocation(line: 82, column: 31, scope: !272)
!275 = !DILocation(line: 82, column: 9, scope: !272)
!276 = !DILocation(line: 83, column: 36, scope: !277)
!277 = distinct !DILexicalBlock(scope: !272, file: !39, line: 83, column: 13)
!278 = !DILocation(line: 83, column: 39, scope: !277)
!279 = !DILocation(line: 83, column: 13, scope: !277)
!280 = !DILocation(line: 83, column: 53, scope: !277)
!281 = !DILocation(line: 83, column: 13, scope: !272)
!282 = !DILocation(line: 84, column: 13, scope: !283)
!283 = distinct !DILexicalBlock(scope: !277, file: !39, line: 83, column: 60)
!284 = !DILocation(line: 85, column: 9, scope: !283)
!285 = !DILocation(line: 86, column: 22, scope: !272)
!286 = !DILocation(line: 86, column: 25, scope: !272)
!287 = !DILocation(line: 86, column: 9, scope: !272)
!288 = !DILocation(line: 87, column: 28, scope: !272)
!289 = !DILocation(line: 87, column: 31, scope: !272)
!290 = !DILocation(line: 87, column: 9, scope: !272)
!291 = distinct !{!291, !266, !292, !126}
!292 = !DILocation(line: 88, column: 5, scope: !228)
!293 = !DILocation(line: 89, column: 1, scope: !228)
!294 = distinct !DISubprogram(name: "release", scope: !37, file: !37, line: 25, type: !215, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!295 = !DILocalVariable(name: "tid", arg: 1, scope: !294, file: !37, line: 25, type: !48)
!296 = !DILocation(line: 25, column: 19, scope: !294)
!297 = !DILocation(line: 27, column: 5, scope: !294)
!298 = !DILocation(line: 27, column: 5, scope: !299)
!299 = distinct !DILexicalBlock(scope: !294, file: !37, line: 27, column: 5)
!300 = !DILocation(line: 27, column: 5, scope: !301)
!301 = distinct !DILexicalBlock(scope: !299, file: !37, line: 27, column: 5)
!302 = !DILocation(line: 27, column: 5, scope: !303)
!303 = distinct !DILexicalBlock(scope: !301, file: !37, line: 27, column: 5)
!304 = !DILocation(line: 28, column: 5, scope: !294)
!305 = !DILocation(line: 29, column: 1, scope: !294)
!306 = distinct !DISubprogram(name: "vmutex_release", scope: !39, file: !39, line: 96, type: !229, scopeLine: 97, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!307 = !DILocalVariable(name: "m", arg: 1, scope: !306, file: !39, line: 96, type: !231)
!308 = !DILocation(line: 96, column: 26, scope: !306)
!309 = !DILocalVariable(name: "old", scope: !306, file: !39, line: 98, type: !48)
!310 = !DILocation(line: 98, column: 15, scope: !306)
!311 = !DILocation(line: 98, column: 41, scope: !306)
!312 = !DILocation(line: 98, column: 44, scope: !306)
!313 = !DILocation(line: 98, column: 21, scope: !306)
!314 = !DILocation(line: 99, column: 29, scope: !315)
!315 = distinct !DILexicalBlock(scope: !306, file: !39, line: 99, column: 9)
!316 = !DILocation(line: 99, column: 32, scope: !315)
!317 = !DILocation(line: 99, column: 9, scope: !315)
!318 = !DILocation(line: 99, column: 41, scope: !315)
!319 = !DILocation(line: 99, column: 46, scope: !315)
!320 = !DILocation(line: 99, column: 49, scope: !315)
!321 = !DILocation(line: 99, column: 53, scope: !315)
!322 = !DILocation(line: 99, column: 9, scope: !306)
!323 = !DILocation(line: 100, column: 22, scope: !324)
!324 = distinct !DILexicalBlock(scope: !315, file: !39, line: 99, column: 60)
!325 = !DILocation(line: 100, column: 25, scope: !324)
!326 = !DILocation(line: 100, column: 9, scope: !324)
!327 = !DILocation(line: 101, column: 5, scope: !324)
!328 = !DILocation(line: 102, column: 1, scope: !306)
!329 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !330, file: !330, line: 723, type: !331, scopeLine: 724, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!330 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/arm32_v7.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "8ee951cf1b7ef2fdbe0e98d85192720a")
!331 = !DISubroutineType(types: !332)
!332 = !{!48, !333, !48, !48}
!333 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !43, size: 32)
!334 = !DILocalVariable(name: "a", arg: 1, scope: !329, file: !330, line: 723, type: !333)
!335 = !DILocation(line: 723, column: 36, scope: !329)
!336 = !DILocalVariable(name: "e", arg: 2, scope: !329, file: !330, line: 723, type: !48)
!337 = !DILocation(line: 723, column: 49, scope: !329)
!338 = !DILocalVariable(name: "v", arg: 3, scope: !329, file: !330, line: 723, type: !48)
!339 = !DILocation(line: 723, column: 62, scope: !329)
!340 = !DILocalVariable(name: "old", scope: !329, file: !330, line: 725, type: !48)
!341 = !DILocation(line: 725, column: 15, scope: !329)
!342 = !DILocalVariable(name: "tmp", scope: !329, file: !330, line: 726, type: !48)
!343 = !DILocation(line: 726, column: 15, scope: !329)
!344 = !DILocation(line: 739, column: 22, scope: !329)
!345 = !DILocation(line: 739, column: 37, scope: !329)
!346 = !DILocation(line: 739, column: 49, scope: !329)
!347 = !DILocation(line: 739, column: 52, scope: !329)
!348 = !DILocation(line: 727, column: 5, scope: !329)
!349 = !{i64 411348, i64 411363, i64 411378, i64 411410, i64 411443, i64 411462, i64 411502, i64 411530, i64 411549, i64 411564}
!350 = !DILocation(line: 741, column: 12, scope: !329)
!351 = !DILocation(line: 741, column: 5, scope: !329)
!352 = distinct !DISubprogram(name: "vatomic_fence_rlx", scope: !330, file: !330, line: 64, type: !73, scopeLine: 65, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!353 = !DILocation(line: 66, column: 5, scope: !352)
!354 = !{i64 2147938250}
!355 = !DILocation(line: 67, column: 1, scope: !352)
!356 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !330, file: !330, line: 111, type: !357, scopeLine: 112, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!357 = !DISubroutineType(types: !358)
!358 = !{!48, !359}
!359 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !360, size: 32)
!360 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !43)
!361 = !DILocalVariable(name: "a", arg: 1, scope: !356, file: !330, line: 111, type: !359)
!362 = !DILocation(line: 111, column: 39, scope: !356)
!363 = !DILocalVariable(name: "val", scope: !356, file: !330, line: 113, type: !48)
!364 = !DILocation(line: 113, column: 15, scope: !356)
!365 = !DILocation(line: 118, column: 19, scope: !356)
!366 = !DILocation(line: 118, column: 22, scope: !356)
!367 = !DILocation(line: 114, column: 5, scope: !356)
!368 = !{i64 394053, i64 394082}
!369 = !DILocation(line: 120, column: 12, scope: !356)
!370 = !DILocation(line: 120, column: 5, scope: !356)
!371 = distinct !DISubprogram(name: "vatomic32_inc_rlx", scope: !372, file: !372, line: 2957, type: !373, scopeLine: 2958, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!372 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!373 = !DISubroutineType(types: !374)
!374 = !{null, !333}
!375 = !DILocalVariable(name: "a", arg: 1, scope: !371, file: !372, line: 2957, type: !333)
!376 = !DILocation(line: 2957, column: 32, scope: !371)
!377 = !DILocation(line: 2959, column: 33, scope: !371)
!378 = !DILocation(line: 2959, column: 11, scope: !371)
!379 = !DILocation(line: 2960, column: 1, scope: !371)
!380 = distinct !DISubprogram(name: "vatomic32_cmpxchg_rlx", scope: !330, file: !330, line: 777, type: !331, scopeLine: 778, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!381 = !DILocalVariable(name: "a", arg: 1, scope: !380, file: !330, line: 777, type: !333)
!382 = !DILocation(line: 777, column: 36, scope: !380)
!383 = !DILocalVariable(name: "e", arg: 2, scope: !380, file: !330, line: 777, type: !48)
!384 = !DILocation(line: 777, column: 49, scope: !380)
!385 = !DILocalVariable(name: "v", arg: 3, scope: !380, file: !330, line: 777, type: !48)
!386 = !DILocation(line: 777, column: 62, scope: !380)
!387 = !DILocalVariable(name: "old", scope: !380, file: !330, line: 779, type: !48)
!388 = !DILocation(line: 779, column: 15, scope: !380)
!389 = !DILocalVariable(name: "tmp", scope: !380, file: !330, line: 780, type: !48)
!390 = !DILocation(line: 780, column: 15, scope: !380)
!391 = !DILocation(line: 793, column: 22, scope: !380)
!392 = !DILocation(line: 793, column: 37, scope: !380)
!393 = !DILocation(line: 793, column: 49, scope: !380)
!394 = !DILocation(line: 793, column: 52, scope: !380)
!395 = !DILocation(line: 781, column: 5, scope: !380)
!396 = !{i64 412926, i64 412941, i64 412956, i64 412988, i64 413021, i64 413040, i64 413080, i64 413108, i64 413127, i64 413142}
!397 = !DILocation(line: 795, column: 12, scope: !380)
!398 = !DILocation(line: 795, column: 5, scope: !380)
!399 = distinct !DISubprogram(name: "vfutex_wait", scope: !58, file: !58, line: 54, type: !400, scopeLine: 55, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!400 = !DISubroutineType(types: !401)
!401 = !{null, !333, !48}
!402 = !DILocalVariable(name: "m", arg: 1, scope: !399, file: !58, line: 54, type: !333)
!403 = !DILocation(line: 54, column: 26, scope: !399)
!404 = !DILocalVariable(name: "v", arg: 2, scope: !399, file: !58, line: 54, type: !48)
!405 = !DILocation(line: 54, column: 39, scope: !399)
!406 = !DILocalVariable(name: "s", scope: !399, file: !58, line: 56, type: !407)
!407 = !DIBasicType(name: "long", size: 32, encoding: DW_ATE_signed)
!408 = !DILocation(line: 56, column: 10, scope: !399)
!409 = !DILocation(line: 57, column: 34, scope: !399)
!410 = !DILocation(line: 57, column: 54, scope: !399)
!411 = !DILocation(line: 57, column: 14, scope: !399)
!412 = !DILocation(line: 57, column: 12, scope: !399)
!413 = !DILocation(line: 58, column: 9, scope: !414)
!414 = distinct !DILexicalBlock(scope: !399, file: !58, line: 58, column: 9)
!415 = !DILocation(line: 58, column: 11, scope: !414)
!416 = !DILocation(line: 58, column: 17, scope: !414)
!417 = !DILocation(line: 58, column: 20, scope: !414)
!418 = !DILocation(line: 58, column: 26, scope: !414)
!419 = !DILocation(line: 58, column: 9, scope: !399)
!420 = !DILocation(line: 59, column: 9, scope: !421)
!421 = distinct !DILexicalBlock(scope: !414, file: !58, line: 58, column: 37)
!422 = !DILocation(line: 62, column: 9, scope: !423)
!423 = distinct !DILexicalBlock(scope: !399, file: !58, line: 62, column: 9)
!424 = !DILocation(line: 62, column: 11, scope: !423)
!425 = !DILocation(line: 62, column: 17, scope: !423)
!426 = !DILocation(line: 62, column: 20, scope: !423)
!427 = !DILocation(line: 62, column: 26, scope: !423)
!428 = !DILocation(line: 62, column: 9, scope: !399)
!429 = !DILocation(line: 63, column: 9, scope: !430)
!430 = distinct !DILexicalBlock(scope: !423, file: !58, line: 62, column: 37)
!431 = !DILocation(line: 64, column: 9, scope: !430)
!432 = !DILocation(line: 66, column: 1, scope: !399)
!433 = distinct !DISubprogram(name: "vatomic32_dec_rlx", scope: !372, file: !372, line: 4065, type: !373, scopeLine: 4066, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!434 = !DILocalVariable(name: "a", arg: 1, scope: !433, file: !372, line: 4065, type: !333)
!435 = !DILocation(line: 4065, column: 32, scope: !433)
!436 = !DILocation(line: 4067, column: 33, scope: !433)
!437 = !DILocation(line: 4067, column: 11, scope: !433)
!438 = !DILocation(line: 4068, column: 1, scope: !433)
!439 = distinct !DISubprogram(name: "vatomic32_get_inc_rlx", scope: !372, file: !372, line: 2517, type: !440, scopeLine: 2518, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!440 = !DISubroutineType(types: !441)
!441 = !{!48, !333}
!442 = !DILocalVariable(name: "a", arg: 1, scope: !439, file: !372, line: 2517, type: !333)
!443 = !DILocation(line: 2517, column: 36, scope: !439)
!444 = !DILocation(line: 2519, column: 34, scope: !439)
!445 = !DILocation(line: 2519, column: 12, scope: !439)
!446 = !DILocation(line: 2519, column: 5, scope: !439)
!447 = distinct !DISubprogram(name: "vatomic32_get_add_rlx", scope: !330, file: !330, line: 1510, type: !448, scopeLine: 1511, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!448 = !DISubroutineType(types: !449)
!449 = !{!48, !333, !48}
!450 = !DILocalVariable(name: "a", arg: 1, scope: !447, file: !330, line: 1510, type: !333)
!451 = !DILocation(line: 1510, column: 36, scope: !447)
!452 = !DILocalVariable(name: "v", arg: 2, scope: !447, file: !330, line: 1510, type: !48)
!453 = !DILocation(line: 1510, column: 49, scope: !447)
!454 = !DILocalVariable(name: "oldv", scope: !447, file: !330, line: 1512, type: !48)
!455 = !DILocation(line: 1512, column: 15, scope: !447)
!456 = !DILocalVariable(name: "newv", scope: !447, file: !330, line: 1513, type: !48)
!457 = !DILocation(line: 1513, column: 15, scope: !447)
!458 = !DILocalVariable(name: "tmp", scope: !447, file: !330, line: 1514, type: !48)
!459 = !DILocation(line: 1514, column: 15, scope: !447)
!460 = !DILocation(line: 1525, column: 19, scope: !447)
!461 = !DILocation(line: 1525, column: 31, scope: !447)
!462 = !DILocation(line: 1525, column: 34, scope: !447)
!463 = !DILocation(line: 1515, column: 5, scope: !447)
!464 = !{i64 434024, i64 434039, i64 434054, i64 434086, i64 434125, i64 434165, i64 434192, i64 434211}
!465 = !DILocation(line: 1528, column: 12, scope: !447)
!466 = !DILocation(line: 1528, column: 5, scope: !447)
!467 = distinct !DISubprogram(name: "_vfutex_call", scope: !58, file: !58, line: 48, type: !468, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!468 = !DISubroutineType(types: !469)
!469 = !{!407, !11, !12, !12}
!470 = !DILocalVariable(name: "uaddr", arg: 1, scope: !467, file: !58, line: 48, type: !11)
!471 = !DILocation(line: 48, column: 19, scope: !467)
!472 = !DILocalVariable(name: "futex_op", arg: 2, scope: !467, file: !58, line: 48, type: !12)
!473 = !DILocation(line: 48, column: 30, scope: !467)
!474 = !DILocalVariable(name: "val", arg: 3, scope: !467, file: !58, line: 48, type: !12)
!475 = !DILocation(line: 48, column: 44, scope: !467)
!476 = !DILocation(line: 50, column: 31, scope: !467)
!477 = !DILocation(line: 50, column: 38, scope: !467)
!478 = !DILocation(line: 50, column: 48, scope: !467)
!479 = !DILocation(line: 50, column: 12, scope: !467)
!480 = !DILocation(line: 50, column: 5, scope: !467)
!481 = distinct !DISubprogram(name: "vatomic32_get_dec_rlx", scope: !372, file: !372, line: 3625, type: !440, scopeLine: 3626, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!482 = !DILocalVariable(name: "a", arg: 1, scope: !481, file: !372, line: 3625, type: !333)
!483 = !DILocation(line: 3625, column: 36, scope: !481)
!484 = !DILocation(line: 3627, column: 34, scope: !481)
!485 = !DILocation(line: 3627, column: 12, scope: !481)
!486 = !DILocation(line: 3627, column: 5, scope: !481)
!487 = distinct !DISubprogram(name: "vatomic32_get_sub_rlx", scope: !330, file: !330, line: 1537, type: !448, scopeLine: 1538, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!488 = !DILocalVariable(name: "a", arg: 1, scope: !487, file: !330, line: 1537, type: !333)
!489 = !DILocation(line: 1537, column: 36, scope: !487)
!490 = !DILocalVariable(name: "v", arg: 2, scope: !487, file: !330, line: 1537, type: !48)
!491 = !DILocation(line: 1537, column: 49, scope: !487)
!492 = !DILocalVariable(name: "oldv", scope: !487, file: !330, line: 1539, type: !48)
!493 = !DILocation(line: 1539, column: 15, scope: !487)
!494 = !DILocalVariable(name: "newv", scope: !487, file: !330, line: 1540, type: !48)
!495 = !DILocation(line: 1540, column: 15, scope: !487)
!496 = !DILocalVariable(name: "tmp", scope: !487, file: !330, line: 1541, type: !48)
!497 = !DILocation(line: 1541, column: 15, scope: !487)
!498 = !DILocation(line: 1552, column: 19, scope: !487)
!499 = !DILocation(line: 1552, column: 31, scope: !487)
!500 = !DILocation(line: 1552, column: 34, scope: !487)
!501 = !DILocation(line: 1542, column: 5, scope: !487)
!502 = !{i64 434790, i64 434805, i64 434820, i64 434852, i64 434891, i64 434931, i64 434958, i64 434977}
!503 = !DILocation(line: 1555, column: 12, scope: !487)
!504 = !DILocation(line: 1555, column: 5, scope: !487)
!505 = distinct !DISubprogram(name: "vatomic32_xchg_rel", scope: !330, file: !330, line: 456, type: !448, scopeLine: 457, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!506 = !DILocalVariable(name: "a", arg: 1, scope: !505, file: !330, line: 456, type: !333)
!507 = !DILocation(line: 456, column: 33, scope: !505)
!508 = !DILocalVariable(name: "v", arg: 2, scope: !505, file: !330, line: 456, type: !48)
!509 = !DILocation(line: 456, column: 46, scope: !505)
!510 = !DILocalVariable(name: "old", scope: !505, file: !330, line: 458, type: !48)
!511 = !DILocation(line: 458, column: 15, scope: !505)
!512 = !DILocalVariable(name: "tmp", scope: !505, file: !330, line: 459, type: !48)
!513 = !DILocation(line: 459, column: 15, scope: !505)
!514 = !DILocation(line: 469, column: 22, scope: !505)
!515 = !DILocation(line: 469, column: 34, scope: !505)
!516 = !DILocation(line: 469, column: 37, scope: !505)
!517 = !DILocation(line: 460, column: 5, scope: !505)
!518 = !{i64 403698, i64 403720, i64 403735, i64 403767, i64 403807, i64 403835, i64 403854}
!519 = !DILocation(line: 471, column: 12, scope: !505)
!520 = !DILocation(line: 471, column: 5, scope: !505)
!521 = distinct !DISubprogram(name: "vfutex_wake", scope: !58, file: !58, line: 69, type: !400, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!522 = !DILocalVariable(name: "m", arg: 1, scope: !521, file: !58, line: 69, type: !333)
!523 = !DILocation(line: 69, column: 26, scope: !521)
!524 = !DILocalVariable(name: "nthreads", arg: 2, scope: !521, file: !58, line: 69, type: !48)
!525 = !DILocation(line: 69, column: 39, scope: !521)
!526 = !DILocalVariable(name: "s", scope: !521, file: !58, line: 71, type: !407)
!527 = !DILocation(line: 71, column: 10, scope: !521)
!528 = !DILocation(line: 72, column: 34, scope: !521)
!529 = !DILocation(line: 72, column: 54, scope: !521)
!530 = !DILocation(line: 72, column: 14, scope: !521)
!531 = !DILocation(line: 72, column: 12, scope: !521)
!532 = !DILocation(line: 73, column: 9, scope: !533)
!533 = distinct !DILexicalBlock(scope: !521, file: !58, line: 73, column: 9)
!534 = !DILocation(line: 73, column: 11, scope: !533)
!535 = !DILocation(line: 73, column: 9, scope: !521)
!536 = !DILocation(line: 74, column: 9, scope: !537)
!537 = distinct !DILexicalBlock(scope: !533, file: !58, line: 73, column: 18)
!538 = !DILocation(line: 75, column: 9, scope: !537)
!539 = !DILocation(line: 77, column: 1, scope: !521)
