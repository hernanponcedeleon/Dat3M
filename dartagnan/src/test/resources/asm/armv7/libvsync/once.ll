; ModuleID = '/opt/libvsync/verify/thread/once.c'
source_filename = "/opt/libvsync/verify/thread/once.c"
target datalayout = "e-m:e-p:32:32-Fi8-i64:64-v128:64:128-a:0:32-n32-S64"
target triple = "armv7-unknown-linux-gnueabihf"

%struct.vatomic32_s = type { i32 }
%struct.run_info_t = type { i32, i32, i8, ptr }

@g_once = dso_local global %struct.vatomic32_s zeroinitializer, align 4, !dbg !0
@g_winner = dso_local global i32 0, align 4, !dbg !38
@.str = private unnamed_addr constant [14 x i8] c"g_winner != 0\00", align 1, !dbg !41
@.str.1 = private unnamed_addr constant [35 x i8] c"/opt/libvsync/verify/thread/once.c\00", align 1, !dbg !47
@__PRETTY_FUNCTION__.verification_once_cb = private unnamed_addr constant [35 x i8] c"void *verification_once_cb(void *)\00", align 1, !dbg !52
@.str.2 = private unnamed_addr constant [9 x i8] c"tid != 0\00", align 1, !dbg !56
@__PRETTY_FUNCTION__.run = private unnamed_addr constant [18 x i8] c"void *run(void *)\00", align 1, !dbg !61
@.str.3 = private unnamed_addr constant [30 x i8] c"tid == (vsize_t)(vuintptr_t)r\00", align 1, !dbg !66
@.str.4 = private unnamed_addr constant [16 x i8] c"g_winner == tid\00", align 1, !dbg !71
@.str.5 = private unnamed_addr constant [16 x i8] c"g_winner != tid\00", align 1, !dbg !76
@g_signal = internal global %struct.vatomic32_s zeroinitializer, align 4, !dbg !78

; Function Attrs: noinline nounwind optnone
define dso_local ptr @verification_once_cb(ptr noundef %0) #0 !dbg !96 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !98, !DIExpression(), !99)
  %3 = load ptr, ptr %2, align 4, !dbg !100
  %4 = ptrtoint ptr %3 to i32, !dbg !101
  store i32 %4, ptr @g_winner, align 4, !dbg !102
  %5 = load i32, ptr @g_winner, align 4, !dbg !103
  %6 = icmp ne i32 %5, 0, !dbg !103
  br i1 %6, label %7, label %8, !dbg !106

7:                                                ; preds = %1
  br label %9, !dbg !106

8:                                                ; preds = %1
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 21, ptr noundef @__PRETTY_FUNCTION__.verification_once_cb) #5, !dbg !103
  unreachable, !dbg !103

9:                                                ; preds = %7
  %10 = load ptr, ptr %2, align 4, !dbg !107
  ret ptr %10, !dbg !108
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local ptr @run(ptr noundef %0) #0 !dbg !109 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !110, !DIExpression(), !111)
    #dbg_declare(ptr %3, !112, !DIExpression(), !113)
  %5 = load ptr, ptr %2, align 4, !dbg !114
  %6 = ptrtoint ptr %5 to i32, !dbg !115
  %7 = add i32 %6, 1, !dbg !116
  store i32 %7, ptr %3, align 4, !dbg !113
  %8 = load i32, ptr %3, align 4, !dbg !117
  %9 = icmp ne i32 %8, 0, !dbg !117
  br i1 %9, label %10, label %11, !dbg !120

10:                                               ; preds = %1
  br label %12, !dbg !120

11:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 29, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !117
  unreachable, !dbg !117

12:                                               ; preds = %10
    #dbg_declare(ptr %4, !121, !DIExpression(), !122)
  %13 = load i32, ptr %3, align 4, !dbg !123
  %14 = inttoptr i32 %13 to ptr, !dbg !124
  %15 = call ptr @vonce_call(ptr noundef @g_once, ptr noundef @verification_once_cb, ptr noundef %14), !dbg !125
  store ptr %15, ptr %4, align 4, !dbg !122
  %16 = load ptr, ptr %4, align 4, !dbg !126
  %17 = icmp ne ptr %16, null, !dbg !128
  br i1 %17, label %18, label %32, !dbg !129

18:                                               ; preds = %12
  %19 = load i32, ptr %3, align 4, !dbg !130
  %20 = load ptr, ptr %4, align 4, !dbg !130
  %21 = ptrtoint ptr %20 to i32, !dbg !130
  %22 = icmp eq i32 %19, %21, !dbg !130
  br i1 %22, label %23, label %24, !dbg !134

23:                                               ; preds = %18
  br label %25, !dbg !134

24:                                               ; preds = %18
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 36, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !130
  unreachable, !dbg !130

25:                                               ; preds = %23
  %26 = load i32, ptr @g_winner, align 4, !dbg !135
  %27 = load i32, ptr %3, align 4, !dbg !135
  %28 = icmp eq i32 %26, %27, !dbg !135
  br i1 %28, label %29, label %30, !dbg !138

29:                                               ; preds = %25
  br label %31, !dbg !138

30:                                               ; preds = %25
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 37, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !135
  unreachable, !dbg !135

31:                                               ; preds = %29
  br label %39, !dbg !139

32:                                               ; preds = %12
  %33 = load i32, ptr @g_winner, align 4, !dbg !140
  %34 = load i32, ptr %3, align 4, !dbg !140
  %35 = icmp ne i32 %33, %34, !dbg !140
  br i1 %35, label %36, label %37, !dbg !144

36:                                               ; preds = %32
  br label %38, !dbg !144

37:                                               ; preds = %32
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 40, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !140
  unreachable, !dbg !140

38:                                               ; preds = %36
  br label %39

39:                                               ; preds = %38, %31
  ret ptr null, !dbg !145
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vonce_call(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !146 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !151, !DIExpression(), !152)
  store ptr %1, ptr %6, align 4
    #dbg_declare(ptr %6, !153, !DIExpression(), !154)
  store ptr %2, ptr %7, align 4
    #dbg_declare(ptr %7, !155, !DIExpression(), !156)
    #dbg_declare(ptr %8, !157, !DIExpression(), !158)
  store ptr null, ptr %8, align 4, !dbg !158
    #dbg_declare(ptr %9, !159, !DIExpression(), !160)
  store i32 0, ptr %9, align 4, !dbg !160
  %10 = load ptr, ptr %5, align 4, !dbg !161
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !163
  %12 = icmp eq i32 %11, 2, !dbg !164
  br i1 %12, label %13, label %14, !dbg !165

13:                                               ; preds = %3
  store ptr null, ptr %4, align 4, !dbg !166
  br label %35, !dbg !166

14:                                               ; preds = %3
  %15 = load ptr, ptr %5, align 4, !dbg !168
  %16 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %15, i32 noundef 0, i32 noundef 1), !dbg !169
  store i32 %16, ptr %9, align 4, !dbg !170
  %17 = load i32, ptr %9, align 4, !dbg !171
  %18 = icmp eq i32 %17, 0, !dbg !173
  br i1 %18, label %19, label %25, !dbg !174

19:                                               ; preds = %14
  %20 = load ptr, ptr %7, align 4, !dbg !175
  %21 = call ptr @verification_once_cb(ptr noundef %20), !dbg !177
  store ptr %21, ptr %8, align 4, !dbg !178
  %22 = load ptr, ptr %5, align 4, !dbg !179
  call void @vatomic32_write_rel(ptr noundef %22, i32 noundef 2), !dbg !180
  %23 = load ptr, ptr %5, align 4, !dbg !181
  call void @vfutex_wake(ptr noundef %23, i32 noundef 2147483647), !dbg !182
  %24 = load ptr, ptr %8, align 4, !dbg !183
  store ptr %24, ptr %4, align 4, !dbg !184
  br label %35, !dbg !184

25:                                               ; preds = %14
  br label %26, !dbg !185

26:                                               ; preds = %29, %25
  %27 = load i32, ptr %9, align 4, !dbg !186
  %28 = icmp eq i32 %27, 1, !dbg !187
  br i1 %28, label %29, label %33, !dbg !185

29:                                               ; preds = %26
  %30 = load ptr, ptr %5, align 4, !dbg !188
  call void @vfutex_wait(ptr noundef %30, i32 noundef 1), !dbg !190
  %31 = load ptr, ptr %5, align 4, !dbg !191
  %32 = call i32 @vatomic32_read_acq(ptr noundef %31), !dbg !192
  store i32 %32, ptr %9, align 4, !dbg !193
  br label %26, !dbg !185, !llvm.loop !194

33:                                               ; preds = %26
  %34 = load ptr, ptr %8, align 4, !dbg !197
  store ptr %34, ptr %4, align 4, !dbg !198
  br label %35, !dbg !198

35:                                               ; preds = %33, %19, %13
  %36 = load ptr, ptr %4, align 4, !dbg !199
  ret ptr %36, !dbg !199
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !200 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @launch_threads(i32 noundef 4, ptr noundef @run), !dbg !204
  ret i32 0, !dbg !205
}

; Function Attrs: noinline nounwind optnone
define internal void @launch_threads(i32 noundef %0, ptr noundef %1) #0 !dbg !206 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store i32 %0, ptr %3, align 4
    #dbg_declare(ptr %3, !209, !DIExpression(), !210)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !211, !DIExpression(), !212)
    #dbg_declare(ptr %5, !213, !DIExpression(), !214)
  %6 = load i32, ptr %3, align 4, !dbg !215
  %7 = mul i32 16, %6, !dbg !216
  %8 = call noalias ptr @malloc(i32 noundef %7) #6, !dbg !217
  store ptr %8, ptr %5, align 4, !dbg !214
  %9 = load ptr, ptr %5, align 4, !dbg !218
  %10 = load i32, ptr %3, align 4, !dbg !219
  %11 = load ptr, ptr %4, align 4, !dbg !220
  call void @create_threads(ptr noundef %9, i32 noundef %10, ptr noundef %11, i1 noundef zeroext true), !dbg !221
  %12 = load ptr, ptr %5, align 4, !dbg !222
  %13 = load i32, ptr %3, align 4, !dbg !223
  call void @await_threads(ptr noundef %12, i32 noundef %13), !dbg !224
  %14 = load ptr, ptr %5, align 4, !dbg !225
  call void @free(ptr noundef %14) #7, !dbg !226
  ret void, !dbg !227
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !228 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !234, !DIExpression(), !235)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !236, !srcloc !237
    #dbg_declare(ptr %3, !238, !DIExpression(), !239)
  %5 = load ptr, ptr %2, align 4, !dbg !240
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !241
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !242
  store i32 %7, ptr %4, align 4, !dbg !242
  %8 = load i32, ptr %4, align 4, !dbg !242
  store i32 %8, ptr %3, align 4, !dbg !239
  call void asm sideeffect "", "~{memory}"() #7, !dbg !243, !srcloc !244
  %9 = load i32, ptr %3, align 4, !dbg !245
  ret i32 %9, !dbg !246
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !247 {
  %4 = alloca ptr, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  %8 = alloca i32, align 4
  %9 = alloca i8, align 1
  store ptr %0, ptr %4, align 4
    #dbg_declare(ptr %4, !251, !DIExpression(), !252)
  store i32 %1, ptr %5, align 4
    #dbg_declare(ptr %5, !253, !DIExpression(), !254)
  store i32 %2, ptr %6, align 4
    #dbg_declare(ptr %6, !255, !DIExpression(), !256)
    #dbg_declare(ptr %7, !257, !DIExpression(), !258)
  %10 = load i32, ptr %5, align 4, !dbg !259
  store i32 %10, ptr %7, align 4, !dbg !258
  call void asm sideeffect "", "~{memory}"() #7, !dbg !260, !srcloc !261
  %11 = load ptr, ptr %4, align 4, !dbg !262
  %12 = getelementptr inbounds %struct.vatomic32_s, ptr %11, i32 0, i32 0, !dbg !263
  %13 = load i32, ptr %6, align 4, !dbg !264
  store i32 %13, ptr %8, align 4, !dbg !265
  %14 = load i32, ptr %7, align 4, !dbg !265
  %15 = load i32, ptr %8, align 4, !dbg !265
  %16 = cmpxchg ptr %12, i32 %14, i32 %15 acquire acquire, align 4, !dbg !265
  %17 = extractvalue { i32, i1 } %16, 0, !dbg !265
  %18 = extractvalue { i32, i1 } %16, 1, !dbg !265
  br i1 %18, label %20, label %19, !dbg !265

19:                                               ; preds = %3
  store i32 %17, ptr %7, align 4, !dbg !265
  br label %20, !dbg !265

20:                                               ; preds = %19, %3
  %21 = zext i1 %18 to i8, !dbg !265
  store i8 %21, ptr %9, align 1, !dbg !265
  %22 = load i8, ptr %9, align 1, !dbg !265
  %23 = trunc i8 %22 to i1, !dbg !265
  call void asm sideeffect "", "~{memory}"() #7, !dbg !266, !srcloc !267
  %24 = load i32, ptr %7, align 4, !dbg !268
  ret i32 %24, !dbg !269
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_write_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !270 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !273, !DIExpression(), !274)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !275, !DIExpression(), !276)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !277, !srcloc !278
  %6 = load ptr, ptr %3, align 4, !dbg !279
  %7 = getelementptr inbounds %struct.vatomic32_s, ptr %6, i32 0, i32 0, !dbg !280
  %8 = load i32, ptr %4, align 4, !dbg !281
  store i32 %8, ptr %5, align 4, !dbg !282
  %9 = load i32, ptr %5, align 4, !dbg !282
  store atomic i32 %9, ptr %7 release, align 4, !dbg !282
  call void asm sideeffect "", "~{memory}"() #7, !dbg !283, !srcloc !284
  ret void, !dbg !285
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wake(ptr noundef %0, i32 noundef %1) #0 !dbg !286 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !287, !DIExpression(), !288)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !289, !DIExpression(), !290)
  br label %5, !dbg !291

5:                                                ; preds = %2
  br label %6, !dbg !292

6:                                                ; preds = %5
  %7 = load ptr, ptr %3, align 4, !dbg !294
  br label %8, !dbg !294

8:                                                ; preds = %6
  %9 = load i32, ptr %4, align 4, !dbg !296
  br label %10, !dbg !296

10:                                               ; preds = %8
  br label %11, !dbg !298

11:                                               ; preds = %10
  br label %12, !dbg !296

12:                                               ; preds = %11
  br label %13, !dbg !294

13:                                               ; preds = %12
  br label %14, !dbg !292

14:                                               ; preds = %13
  call void @vatomic32_inc_rel(ptr noundef @g_signal), !dbg !300
  ret void, !dbg !301
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wait(ptr noundef %0, i32 noundef %1) #0 !dbg !302 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !303, !DIExpression(), !304)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !305, !DIExpression(), !306)
    #dbg_declare(ptr %5, !307, !DIExpression(), !308)
  %6 = call i32 @vatomic32_read_acq(ptr noundef @g_signal), !dbg !309
  store i32 %6, ptr %5, align 4, !dbg !308
  %7 = load ptr, ptr %3, align 4, !dbg !310
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !312
  %9 = load i32, ptr %4, align 4, !dbg !313
  %10 = icmp ne i32 %8, %9, !dbg !314
  br i1 %10, label %11, label %12, !dbg !315

11:                                               ; preds = %2
  br label %15, !dbg !316

12:                                               ; preds = %2
  %13 = load i32, ptr %5, align 4, !dbg !317
  %14 = call i32 @vatomic32_await_neq_rlx(ptr noundef @g_signal, i32 noundef %13), !dbg !318
  br label %15, !dbg !319

15:                                               ; preds = %12, %11
  ret void, !dbg !319
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !320 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !324, !DIExpression(), !325)
  %3 = load ptr, ptr %2, align 4, !dbg !326
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !327
  ret void, !dbg !328
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !329 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !332, !DIExpression(), !333)
  %3 = load ptr, ptr %2, align 4, !dbg !334
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !335
  ret i32 %4, !dbg !336
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !337 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !340, !DIExpression(), !341)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !342, !DIExpression(), !343)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !344, !srcloc !345
    #dbg_declare(ptr %5, !346, !DIExpression(), !347)
  %8 = load ptr, ptr %3, align 4, !dbg !348
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !349
  %10 = load i32, ptr %4, align 4, !dbg !350
  store i32 %10, ptr %6, align 4, !dbg !351
  %11 = load i32, ptr %6, align 4, !dbg !351
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !351
  store i32 %12, ptr %7, align 4, !dbg !351
  %13 = load i32, ptr %7, align 4, !dbg !351
  store i32 %13, ptr %5, align 4, !dbg !347
  call void asm sideeffect "", "~{memory}"() #7, !dbg !352, !srcloc !353
  %14 = load i32, ptr %5, align 4, !dbg !354
  ret i32 %14, !dbg !355
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !356 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !357, !DIExpression(), !358)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !359, !srcloc !360
    #dbg_declare(ptr %3, !361, !DIExpression(), !362)
  %5 = load ptr, ptr %2, align 4, !dbg !363
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !364
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !365
  store i32 %7, ptr %4, align 4, !dbg !365
  %8 = load i32, ptr %4, align 4, !dbg !365
  store i32 %8, ptr %3, align 4, !dbg !362
  call void asm sideeffect "", "~{memory}"() #7, !dbg !366, !srcloc !367
  %9 = load i32, ptr %3, align 4, !dbg !368
  ret i32 %9, !dbg !369
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !370 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !373, !DIExpression(), !374)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !375, !DIExpression(), !376)
    #dbg_declare(ptr %5, !377, !DIExpression(), !378)
  store i32 0, ptr %5, align 4, !dbg !378
    #dbg_declare(ptr %6, !379, !DIExpression(), !381)
  store i32 0, ptr %6, align 4, !dbg !381
  br label %7, !dbg !381

7:                                                ; preds = %18, %2
  %8 = load ptr, ptr %3, align 4, !dbg !382
  %9 = call i32 @vatomic32_read_rlx(ptr noundef %8), !dbg !382
  store i32 %9, ptr %5, align 4, !dbg !382
  %10 = load i32, ptr %5, align 4, !dbg !382
  %11 = load i32, ptr %4, align 4, !dbg !382
  %12 = icmp eq i32 %10, %11, !dbg !382
  %13 = zext i1 %12 to i32, !dbg !382
  store i32 %13, ptr %6, align 4, !dbg !382
  %14 = load i32, ptr %6, align 4, !dbg !382
  %15 = icmp ne i32 %14, 0, !dbg !381
  br i1 %15, label %16, label %19, !dbg !381

16:                                               ; preds = %7
  br label %17, !dbg !384

17:                                               ; preds = %16
  br label %18, !dbg !386

18:                                               ; preds = %17
  br label %7, !dbg !382, !llvm.loop !388

19:                                               ; preds = %7
  %20 = load i32, ptr %5, align 4, !dbg !390
  ret i32 %20, !dbg !391
}

; Function Attrs: nounwind allocsize(0)
declare noalias ptr @malloc(i32 noundef) #2

; Function Attrs: noinline nounwind optnone
define internal void @create_threads(ptr noundef %0, i32 noundef %1, ptr noundef %2, i1 noundef zeroext %3) #0 !dbg !392 {
  %5 = alloca ptr, align 4
  %6 = alloca i32, align 4
  %7 = alloca ptr, align 4
  %8 = alloca i8, align 1
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !395, !DIExpression(), !396)
  store i32 %1, ptr %6, align 4
    #dbg_declare(ptr %6, !397, !DIExpression(), !398)
  store ptr %2, ptr %7, align 4
    #dbg_declare(ptr %7, !399, !DIExpression(), !400)
  %10 = zext i1 %3 to i8
  store i8 %10, ptr %8, align 1
    #dbg_declare(ptr %8, !401, !DIExpression(), !402)
    #dbg_declare(ptr %9, !403, !DIExpression(), !404)
  store i32 0, ptr %9, align 4, !dbg !404
  store i32 0, ptr %9, align 4, !dbg !405
  br label %11, !dbg !407

11:                                               ; preds = %41, %4
  %12 = load i32, ptr %9, align 4, !dbg !408
  %13 = load i32, ptr %6, align 4, !dbg !410
  %14 = icmp ult i32 %12, %13, !dbg !411
  br i1 %14, label %15, label %44, !dbg !412

15:                                               ; preds = %11
  %16 = load i32, ptr %9, align 4, !dbg !413
  %17 = load ptr, ptr %5, align 4, !dbg !415
  %18 = load i32, ptr %9, align 4, !dbg !416
  %19 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 %18, !dbg !415
  %20 = getelementptr inbounds %struct.run_info_t, ptr %19, i32 0, i32 1, !dbg !417
  store i32 %16, ptr %20, align 4, !dbg !418
  %21 = load ptr, ptr %7, align 4, !dbg !419
  %22 = load ptr, ptr %5, align 4, !dbg !420
  %23 = load i32, ptr %9, align 4, !dbg !421
  %24 = getelementptr inbounds %struct.run_info_t, ptr %22, i32 %23, !dbg !420
  %25 = getelementptr inbounds %struct.run_info_t, ptr %24, i32 0, i32 3, !dbg !422
  store ptr %21, ptr %25, align 4, !dbg !423
  %26 = load i8, ptr %8, align 1, !dbg !424
  %27 = trunc i8 %26 to i1, !dbg !424
  %28 = load ptr, ptr %5, align 4, !dbg !425
  %29 = load i32, ptr %9, align 4, !dbg !426
  %30 = getelementptr inbounds %struct.run_info_t, ptr %28, i32 %29, !dbg !425
  %31 = getelementptr inbounds %struct.run_info_t, ptr %30, i32 0, i32 2, !dbg !427
  %32 = zext i1 %27 to i8, !dbg !428
  store i8 %32, ptr %31, align 4, !dbg !428
  %33 = load ptr, ptr %5, align 4, !dbg !429
  %34 = load i32, ptr %9, align 4, !dbg !430
  %35 = getelementptr inbounds %struct.run_info_t, ptr %33, i32 %34, !dbg !429
  %36 = getelementptr inbounds %struct.run_info_t, ptr %35, i32 0, i32 0, !dbg !431
  %37 = load ptr, ptr %5, align 4, !dbg !432
  %38 = load i32, ptr %9, align 4, !dbg !433
  %39 = getelementptr inbounds %struct.run_info_t, ptr %37, i32 %38, !dbg !432
  %40 = call i32 @pthread_create(ptr noundef %36, ptr noundef null, ptr noundef @common_run, ptr noundef %39) #7, !dbg !434
  br label %41, !dbg !435

41:                                               ; preds = %15
  %42 = load i32, ptr %9, align 4, !dbg !436
  %43 = add i32 %42, 1, !dbg !436
  store i32 %43, ptr %9, align 4, !dbg !436
  br label %11, !dbg !437, !llvm.loop !438

44:                                               ; preds = %11
  ret void, !dbg !440
}

; Function Attrs: noinline nounwind optnone
define internal void @await_threads(ptr noundef %0, i32 noundef %1) #0 !dbg !441 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !444, !DIExpression(), !445)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !446, !DIExpression(), !447)
    #dbg_declare(ptr %5, !448, !DIExpression(), !449)
  store i32 0, ptr %5, align 4, !dbg !449
  store i32 0, ptr %5, align 4, !dbg !450
  br label %6, !dbg !452

6:                                                ; preds = %17, %2
  %7 = load i32, ptr %5, align 4, !dbg !453
  %8 = load i32, ptr %4, align 4, !dbg !455
  %9 = icmp ult i32 %7, %8, !dbg !456
  br i1 %9, label %10, label %20, !dbg !457

10:                                               ; preds = %6
  %11 = load ptr, ptr %3, align 4, !dbg !458
  %12 = load i32, ptr %5, align 4, !dbg !460
  %13 = getelementptr inbounds %struct.run_info_t, ptr %11, i32 %12, !dbg !458
  %14 = getelementptr inbounds %struct.run_info_t, ptr %13, i32 0, i32 0, !dbg !461
  %15 = load i32, ptr %14, align 4, !dbg !461
  %16 = call i32 @pthread_join(i32 noundef %15, ptr noundef null), !dbg !462
  br label %17, !dbg !463

17:                                               ; preds = %10
  %18 = load i32, ptr %5, align 4, !dbg !464
  %19 = add i32 %18, 1, !dbg !464
  store i32 %19, ptr %5, align 4, !dbg !464
  br label %6, !dbg !465, !llvm.loop !466

20:                                               ; preds = %6
  ret void, !dbg !468
}

; Function Attrs: nounwind
declare void @free(ptr noundef) #3

; Function Attrs: nounwind
declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #3

; Function Attrs: noinline nounwind optnone
define internal ptr @common_run(ptr noundef %0) #0 !dbg !469 {
  %2 = alloca ptr, align 4
  %3 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !470, !DIExpression(), !471)
    #dbg_declare(ptr %3, !472, !DIExpression(), !473)
  %4 = load ptr, ptr %2, align 4, !dbg !474
  store ptr %4, ptr %3, align 4, !dbg !473
  %5 = load ptr, ptr %3, align 4, !dbg !475
  %6 = getelementptr inbounds %struct.run_info_t, ptr %5, i32 0, i32 2, !dbg !477
  %7 = load i8, ptr %6, align 4, !dbg !477
  %8 = trunc i8 %7 to i1, !dbg !477
  br i1 %8, label %9, label %13, !dbg !478

9:                                                ; preds = %1
  %10 = load ptr, ptr %3, align 4, !dbg !479
  %11 = getelementptr inbounds %struct.run_info_t, ptr %10, i32 0, i32 1, !dbg !480
  %12 = load i32, ptr %11, align 4, !dbg !480
  call void @set_cpu_affinity(i32 noundef %12), !dbg !481
  br label %13, !dbg !481

13:                                               ; preds = %9, %1
  %14 = load ptr, ptr %3, align 4, !dbg !482
  %15 = getelementptr inbounds %struct.run_info_t, ptr %14, i32 0, i32 3, !dbg !483
  %16 = load ptr, ptr %15, align 4, !dbg !483
  %17 = load ptr, ptr %3, align 4, !dbg !484
  %18 = getelementptr inbounds %struct.run_info_t, ptr %17, i32 0, i32 1, !dbg !485
  %19 = load i32, ptr %18, align 4, !dbg !485
  %20 = inttoptr i32 %19 to ptr, !dbg !486
  %21 = call ptr %16(ptr noundef %20), !dbg !482
  ret ptr %21, !dbg !487
}

; Function Attrs: noinline nounwind optnone
define internal void @set_cpu_affinity(i32 noundef %0) #0 !dbg !488 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !491, !DIExpression(), !492)
  br label %3, !dbg !493

3:                                                ; preds = %1
  br label %4, !dbg !494

4:                                                ; preds = %3
  %5 = load i32, ptr %2, align 4, !dbg !496
  br label %6, !dbg !496

6:                                                ; preds = %4
  br label %7, !dbg !498

7:                                                ; preds = %6
  br label %8, !dbg !496

8:                                                ; preds = %7
  br label %9, !dbg !494

9:                                                ; preds = %8
  ret void, !dbg !500
}

declare i32 @pthread_join(i32 noundef, ptr noundef) #4

attributes #0 = { noinline nounwind optnone "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #1 = { cold noreturn nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #2 = { nounwind allocsize(0) "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #3 = { nounwind "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #4 = { "frame-pointer"="all" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="generic" "target-features"="+armv7-a,+dsp,+fp64,+vfp2,+vfp2sp,+vfp3d16,+vfp3d16sp,-aes,-d32,-fp-armv8,-fp-armv8d16,-fp-armv8d16sp,-fp-armv8sp,-fp16,-fp16fml,-fullfp16,-neon,-sha2,-thumb-mode,-vfp3,-vfp3sp,-vfp4,-vfp4d16,-vfp4d16sp,-vfp4sp" }
attributes #5 = { cold noreturn nounwind }
attributes #6 = { nounwind allocsize(0) }
attributes #7 = { nounwind }

!llvm.dbg.cu = !{!2}
!llvm.module.flags = !{!88, !89, !90, !91, !92, !93, !94}
!llvm.ident = !{!95}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_once", scope: !2, file: !40, line: 14, type: !86, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !37, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/verify/thread/once.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "8c3ac83afdeb953215766b08181562d4")
!4 = !{!5, !10, !13, !14, !19}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !6, line: 51, baseType: !7)
!6 = !DIFile(filename: "libvsync/vatomic/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0a645497e60a8b001027a35c80aef64e")
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !8, line: 18, baseType: !9)
!8 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!9 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !6, line: 45, baseType: !11)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !12, line: 85, baseType: !9)
!12 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !6, line: 43, baseType: !15)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !16, line: 26, baseType: !17)
!16 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !18, line: 42, baseType: !9)
!18 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "run_info_t", file: !21, line: 46, baseType: !22)
!21 = !DIFile(filename: "libvsync/test/include/test/thread_launcher.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "6c0e764b4717a6c250de9f7099604c45")
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !21, line: 41, size: 128, elements: !23)
!23 = !{!24, !28, !29, !32}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !22, file: !21, line: 42, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !26, line: 27, baseType: !27)
!26 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!27 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !22, file: !21, line: 43, baseType: !5, size: 32, offset: 32)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "assign_me_to_core", scope: !22, file: !21, line: 44, baseType: !30, size: 8, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !6, line: 52, baseType: !31)
!31 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "run_fun", scope: !22, file: !21, line: 45, baseType: !33, size: 32, offset: 96)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "thread_fun_t", file: !21, line: 39, baseType: !34)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DISubroutineType(types: !36)
!36 = !{!13, !13}
!37 = !{!0, !38, !41, !47, !52, !56, !61, !66, !71, !76, !78}
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "g_winner", scope: !2, file: !40, line: 15, type: !5, isLocal: false, isDefinition: true)
!40 = !DIFile(filename: "libvsync/verify/thread/once.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "8c3ac83afdeb953215766b08181562d4")
!41 = !DIGlobalVariableExpression(var: !42, expr: !DIExpression())
!42 = distinct !DIGlobalVariable(scope: null, file: !40, line: 21, type: !43, isLocal: true, isDefinition: true)
!43 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 112, elements: !45)
!44 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_unsigned_char)
!45 = !{!46}
!46 = !DISubrange(count: 14)
!47 = !DIGlobalVariableExpression(var: !48, expr: !DIExpression())
!48 = distinct !DIGlobalVariable(scope: null, file: !40, line: 21, type: !49, isLocal: true, isDefinition: true)
!49 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 280, elements: !50)
!50 = !{!51}
!51 = !DISubrange(count: 35)
!52 = !DIGlobalVariableExpression(var: !53, expr: !DIExpression())
!53 = distinct !DIGlobalVariable(scope: null, file: !40, line: 21, type: !54, isLocal: true, isDefinition: true)
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 280, elements: !50)
!55 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !44)
!56 = !DIGlobalVariableExpression(var: !57, expr: !DIExpression())
!57 = distinct !DIGlobalVariable(scope: null, file: !40, line: 29, type: !58, isLocal: true, isDefinition: true)
!58 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 72, elements: !59)
!59 = !{!60}
!60 = !DISubrange(count: 9)
!61 = !DIGlobalVariableExpression(var: !62, expr: !DIExpression())
!62 = distinct !DIGlobalVariable(scope: null, file: !40, line: 29, type: !63, isLocal: true, isDefinition: true)
!63 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 144, elements: !64)
!64 = !{!65}
!65 = !DISubrange(count: 18)
!66 = !DIGlobalVariableExpression(var: !67, expr: !DIExpression())
!67 = distinct !DIGlobalVariable(scope: null, file: !40, line: 36, type: !68, isLocal: true, isDefinition: true)
!68 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 240, elements: !69)
!69 = !{!70}
!70 = !DISubrange(count: 30)
!71 = !DIGlobalVariableExpression(var: !72, expr: !DIExpression())
!72 = distinct !DIGlobalVariable(scope: null, file: !40, line: 37, type: !73, isLocal: true, isDefinition: true)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 128, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 16)
!76 = !DIGlobalVariableExpression(var: !77, expr: !DIExpression())
!77 = distinct !DIGlobalVariable(scope: null, file: !40, line: 40, type: !73, isLocal: true, isDefinition: true)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(name: "g_signal", scope: !2, file: !80, line: 21, type: !81, isLocal: true, isDefinition: true)
!80 = !DIFile(filename: "libvsync/include/vsync/thread/internal/futex_mock_safety.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d683ad2e45b1b0d8213e213f2a464d8b")
!81 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !82, line: 35, baseType: !83)
!82 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!83 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !82, line: 33, size: 32, align: 32, elements: !84)
!84 = !{!85}
!85 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !83, file: !82, line: 34, baseType: !14, size: 32)
!86 = !DIDerivedType(tag: DW_TAG_typedef, name: "vonce_t", file: !87, line: 26, baseType: !81)
!87 = !DIFile(filename: "libvsync/include/vsync/thread/once.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "d5fca0cd13ce5ab0b3d639692d0f1d7a")
!88 = !{i32 7, !"Dwarf Version", i32 5}
!89 = !{i32 2, !"Debug Info Version", i32 3}
!90 = !{i32 1, !"wchar_size", i32 4}
!91 = !{i32 1, !"min_enum_size", i32 4}
!92 = !{i32 8, !"PIC Level", i32 2}
!93 = !{i32 7, !"PIE Level", i32 2}
!94 = !{i32 7, !"frame-pointer", i32 2}
!95 = !{!"Debian clang version 19.1.7 (3+b1)"}
!96 = distinct !DISubprogram(name: "verification_once_cb", scope: !40, file: !40, line: 18, type: !35, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!97 = !{}
!98 = !DILocalVariable(name: "arg", arg: 1, scope: !96, file: !40, line: 18, type: !13)
!99 = !DILocation(line: 18, column: 28, scope: !96)
!100 = !DILocation(line: 20, column: 37, scope: !96)
!101 = !DILocation(line: 20, column: 25, scope: !96)
!102 = !DILocation(line: 20, column: 14, scope: !96)
!103 = !DILocation(line: 21, column: 5, scope: !104)
!104 = distinct !DILexicalBlock(scope: !105, file: !40, line: 21, column: 5)
!105 = distinct !DILexicalBlock(scope: !96, file: !40, line: 21, column: 5)
!106 = !DILocation(line: 21, column: 5, scope: !105)
!107 = !DILocation(line: 22, column: 12, scope: !96)
!108 = !DILocation(line: 22, column: 5, scope: !96)
!109 = distinct !DISubprogram(name: "run", scope: !40, file: !40, line: 26, type: !35, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !97)
!110 = !DILocalVariable(name: "arg", arg: 1, scope: !109, file: !40, line: 26, type: !13)
!111 = !DILocation(line: 26, column: 11, scope: !109)
!112 = !DILocalVariable(name: "tid", scope: !109, file: !40, line: 28, type: !5)
!113 = !DILocation(line: 28, column: 13, scope: !109)
!114 = !DILocation(line: 28, column: 41, scope: !109)
!115 = !DILocation(line: 28, column: 29, scope: !109)
!116 = !DILocation(line: 28, column: 46, scope: !109)
!117 = !DILocation(line: 29, column: 5, scope: !118)
!118 = distinct !DILexicalBlock(scope: !119, file: !40, line: 29, column: 5)
!119 = distinct !DILexicalBlock(scope: !109, file: !40, line: 29, column: 5)
!120 = !DILocation(line: 29, column: 5, scope: !119)
!121 = !DILocalVariable(name: "r", scope: !109, file: !40, line: 31, type: !13)
!122 = !DILocation(line: 31, column: 11, scope: !109)
!123 = !DILocation(line: 32, column: 71, scope: !109)
!124 = !DILocation(line: 32, column: 51, scope: !109)
!125 = !DILocation(line: 32, column: 9, scope: !109)
!126 = !DILocation(line: 34, column: 9, scope: !127)
!127 = distinct !DILexicalBlock(scope: !109, file: !40, line: 34, column: 9)
!128 = !DILocation(line: 34, column: 11, scope: !127)
!129 = !DILocation(line: 34, column: 9, scope: !109)
!130 = !DILocation(line: 36, column: 9, scope: !131)
!131 = distinct !DILexicalBlock(scope: !132, file: !40, line: 36, column: 9)
!132 = distinct !DILexicalBlock(scope: !133, file: !40, line: 36, column: 9)
!133 = distinct !DILexicalBlock(scope: !127, file: !40, line: 34, column: 20)
!134 = !DILocation(line: 36, column: 9, scope: !132)
!135 = !DILocation(line: 37, column: 9, scope: !136)
!136 = distinct !DILexicalBlock(scope: !137, file: !40, line: 37, column: 9)
!137 = distinct !DILexicalBlock(scope: !133, file: !40, line: 37, column: 9)
!138 = !DILocation(line: 37, column: 9, scope: !137)
!139 = !DILocation(line: 38, column: 5, scope: !133)
!140 = !DILocation(line: 40, column: 9, scope: !141)
!141 = distinct !DILexicalBlock(scope: !142, file: !40, line: 40, column: 9)
!142 = distinct !DILexicalBlock(scope: !143, file: !40, line: 40, column: 9)
!143 = distinct !DILexicalBlock(scope: !127, file: !40, line: 38, column: 12)
!144 = !DILocation(line: 40, column: 9, scope: !142)
!145 = !DILocation(line: 42, column: 5, scope: !109)
!146 = distinct !DISubprogram(name: "vonce_call", scope: !87, file: !87, line: 53, type: !147, scopeLine: 54, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!147 = !DISubroutineType(types: !148)
!148 = !{!13, !149, !150, !13}
!149 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !86, size: 32)
!150 = !DIDerivedType(tag: DW_TAG_typedef, name: "vonce_cb", file: !87, line: 34, baseType: !34)
!151 = !DILocalVariable(name: "o", arg: 1, scope: !146, file: !87, line: 53, type: !149)
!152 = !DILocation(line: 53, column: 21, scope: !146)
!153 = !DILocalVariable(name: "cb", arg: 2, scope: !146, file: !87, line: 53, type: !150)
!154 = !DILocation(line: 53, column: 33, scope: !146)
!155 = !DILocalVariable(name: "arg", arg: 3, scope: !146, file: !87, line: 53, type: !13)
!156 = !DILocation(line: 53, column: 43, scope: !146)
!157 = !DILocalVariable(name: "ret", scope: !146, file: !87, line: 55, type: !13)
!158 = !DILocation(line: 55, column: 11, scope: !146)
!159 = !DILocalVariable(name: "state", scope: !146, file: !87, line: 56, type: !14)
!160 = !DILocation(line: 56, column: 15, scope: !146)
!161 = !DILocation(line: 58, column: 28, scope: !162)
!162 = distinct !DILexicalBlock(scope: !146, file: !87, line: 58, column: 9)
!163 = !DILocation(line: 58, column: 9, scope: !162)
!164 = !DILocation(line: 58, column: 31, scope: !162)
!165 = !DILocation(line: 58, column: 9, scope: !146)
!166 = !DILocation(line: 59, column: 9, scope: !167)
!167 = distinct !DILexicalBlock(scope: !162, file: !87, line: 58, column: 46)
!168 = !DILocation(line: 62, column: 35, scope: !146)
!169 = !DILocation(line: 62, column: 13, scope: !146)
!170 = !DILocation(line: 62, column: 11, scope: !146)
!171 = !DILocation(line: 63, column: 9, scope: !172)
!172 = distinct !DILexicalBlock(scope: !146, file: !87, line: 63, column: 9)
!173 = !DILocation(line: 63, column: 15, scope: !172)
!174 = !DILocation(line: 63, column: 9, scope: !146)
!175 = !DILocation(line: 65, column: 36, scope: !176)
!176 = distinct !DILexicalBlock(scope: !172, file: !87, line: 63, column: 30)
!177 = !DILocation(line: 65, column: 15, scope: !176)
!178 = !DILocation(line: 65, column: 13, scope: !176)
!179 = !DILocation(line: 69, column: 29, scope: !176)
!180 = !DILocation(line: 69, column: 9, scope: !176)
!181 = !DILocation(line: 70, column: 21, scope: !176)
!182 = !DILocation(line: 70, column: 9, scope: !176)
!183 = !DILocation(line: 71, column: 16, scope: !176)
!184 = !DILocation(line: 71, column: 9, scope: !176)
!185 = !DILocation(line: 74, column: 5, scope: !146)
!186 = !DILocation(line: 74, column: 12, scope: !146)
!187 = !DILocation(line: 74, column: 18, scope: !146)
!188 = !DILocation(line: 75, column: 21, scope: !189)
!189 = distinct !DILexicalBlock(scope: !146, file: !87, line: 74, column: 33)
!190 = !DILocation(line: 75, column: 9, scope: !189)
!191 = !DILocation(line: 76, column: 36, scope: !189)
!192 = !DILocation(line: 76, column: 17, scope: !189)
!193 = !DILocation(line: 76, column: 15, scope: !189)
!194 = distinct !{!194, !185, !195, !196}
!195 = !DILocation(line: 77, column: 5, scope: !146)
!196 = !{!"llvm.loop.mustprogress"}
!197 = !DILocation(line: 78, column: 12, scope: !146)
!198 = !DILocation(line: 78, column: 5, scope: !146)
!199 = !DILocation(line: 79, column: 1, scope: !146)
!200 = distinct !DISubprogram(name: "main", scope: !40, file: !40, line: 46, type: !201, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!201 = !DISubroutineType(types: !202)
!202 = !{!203}
!203 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!204 = !DILocation(line: 48, column: 5, scope: !200)
!205 = !DILocation(line: 49, column: 5, scope: !200)
!206 = distinct !DISubprogram(name: "launch_threads", scope: !21, file: !21, line: 119, type: !207, scopeLine: 120, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!207 = !DISubroutineType(types: !208)
!208 = !{null, !5, !33}
!209 = !DILocalVariable(name: "thread_count", arg: 1, scope: !206, file: !21, line: 119, type: !5)
!210 = !DILocation(line: 119, column: 24, scope: !206)
!211 = !DILocalVariable(name: "fun", arg: 2, scope: !206, file: !21, line: 119, type: !33)
!212 = !DILocation(line: 119, column: 51, scope: !206)
!213 = !DILocalVariable(name: "threads", scope: !206, file: !21, line: 121, type: !19)
!214 = !DILocation(line: 121, column: 17, scope: !206)
!215 = !DILocation(line: 121, column: 55, scope: !206)
!216 = !DILocation(line: 121, column: 53, scope: !206)
!217 = !DILocation(line: 121, column: 27, scope: !206)
!218 = !DILocation(line: 123, column: 20, scope: !206)
!219 = !DILocation(line: 123, column: 29, scope: !206)
!220 = !DILocation(line: 123, column: 43, scope: !206)
!221 = !DILocation(line: 123, column: 5, scope: !206)
!222 = !DILocation(line: 125, column: 19, scope: !206)
!223 = !DILocation(line: 125, column: 28, scope: !206)
!224 = !DILocation(line: 125, column: 5, scope: !206)
!225 = !DILocation(line: 127, column: 10, scope: !206)
!226 = !DILocation(line: 127, column: 5, scope: !206)
!227 = !DILocation(line: 128, column: 1, scope: !206)
!228 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !229, file: !229, line: 179, type: !230, scopeLine: 180, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!229 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "0c3ec6df2f26018f35fe6ca81ab8f3c9")
!230 = !DISubroutineType(types: !231)
!231 = !{!14, !232}
!232 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !233, size: 32)
!233 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !81)
!234 = !DILocalVariable(name: "a", arg: 1, scope: !228, file: !229, line: 179, type: !232)
!235 = !DILocation(line: 179, column: 39, scope: !228)
!236 = !DILocation(line: 181, column: 5, scope: !228)
!237 = !{i64 2148171833}
!238 = !DILocalVariable(name: "tmp", scope: !228, file: !229, line: 182, type: !14)
!239 = !DILocation(line: 182, column: 15, scope: !228)
!240 = !DILocation(line: 182, column: 49, scope: !228)
!241 = !DILocation(line: 182, column: 52, scope: !228)
!242 = !DILocation(line: 182, column: 32, scope: !228)
!243 = !DILocation(line: 183, column: 5, scope: !228)
!244 = !{i64 2148171873}
!245 = !DILocation(line: 184, column: 12, scope: !228)
!246 = !DILocation(line: 184, column: 5, scope: !228)
!247 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !229, file: !229, line: 1083, type: !248, scopeLine: 1084, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!248 = !DISubroutineType(types: !249)
!249 = !{!14, !250, !14, !14}
!250 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !81, size: 32)
!251 = !DILocalVariable(name: "a", arg: 1, scope: !247, file: !229, line: 1083, type: !250)
!252 = !DILocation(line: 1083, column: 36, scope: !247)
!253 = !DILocalVariable(name: "e", arg: 2, scope: !247, file: !229, line: 1083, type: !14)
!254 = !DILocation(line: 1083, column: 49, scope: !247)
!255 = !DILocalVariable(name: "v", arg: 3, scope: !247, file: !229, line: 1083, type: !14)
!256 = !DILocation(line: 1083, column: 62, scope: !247)
!257 = !DILocalVariable(name: "exp", scope: !247, file: !229, line: 1085, type: !14)
!258 = !DILocation(line: 1085, column: 15, scope: !247)
!259 = !DILocation(line: 1085, column: 32, scope: !247)
!260 = !DILocation(line: 1086, column: 5, scope: !247)
!261 = !{i64 2148176687}
!262 = !DILocation(line: 1087, column: 34, scope: !247)
!263 = !DILocation(line: 1087, column: 37, scope: !247)
!264 = !DILocation(line: 1087, column: 58, scope: !247)
!265 = !DILocation(line: 1087, column: 5, scope: !247)
!266 = !DILocation(line: 1089, column: 5, scope: !247)
!267 = !{i64 2148176729}
!268 = !DILocation(line: 1090, column: 12, scope: !247)
!269 = !DILocation(line: 1090, column: 5, scope: !247)
!270 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !229, file: !229, line: 428, type: !271, scopeLine: 429, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!271 = !DISubroutineType(types: !272)
!272 = !{null, !250, !14}
!273 = !DILocalVariable(name: "a", arg: 1, scope: !270, file: !229, line: 428, type: !250)
!274 = !DILocation(line: 428, column: 34, scope: !270)
!275 = !DILocalVariable(name: "v", arg: 2, scope: !270, file: !229, line: 428, type: !14)
!276 = !DILocation(line: 428, column: 47, scope: !270)
!277 = !DILocation(line: 430, column: 5, scope: !270)
!278 = !{i64 2148173237}
!279 = !DILocation(line: 431, column: 23, scope: !270)
!280 = !DILocation(line: 431, column: 26, scope: !270)
!281 = !DILocation(line: 431, column: 30, scope: !270)
!282 = !DILocation(line: 431, column: 5, scope: !270)
!283 = !DILocation(line: 432, column: 5, scope: !270)
!284 = !{i64 2148173277}
!285 = !DILocation(line: 433, column: 1, scope: !270)
!286 = distinct !DISubprogram(name: "vfutex_wake", scope: !80, file: !80, line: 33, type: !271, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!287 = !DILocalVariable(name: "m", arg: 1, scope: !286, file: !80, line: 33, type: !250)
!288 = !DILocation(line: 33, column: 26, scope: !286)
!289 = !DILocalVariable(name: "v", arg: 2, scope: !286, file: !80, line: 33, type: !14)
!290 = !DILocation(line: 33, column: 39, scope: !286)
!291 = !DILocation(line: 35, column: 5, scope: !286)
!292 = !DILocation(line: 35, column: 5, scope: !293)
!293 = distinct !DILexicalBlock(scope: !286, file: !80, line: 35, column: 5)
!294 = !DILocation(line: 35, column: 5, scope: !295)
!295 = distinct !DILexicalBlock(scope: !293, file: !80, line: 35, column: 5)
!296 = !DILocation(line: 35, column: 5, scope: !297)
!297 = distinct !DILexicalBlock(scope: !295, file: !80, line: 35, column: 5)
!298 = !DILocation(line: 35, column: 5, scope: !299)
!299 = distinct !DILexicalBlock(scope: !297, file: !80, line: 35, column: 5)
!300 = !DILocation(line: 36, column: 5, scope: !286)
!301 = !DILocation(line: 37, column: 1, scope: !286)
!302 = distinct !DISubprogram(name: "vfutex_wait", scope: !80, file: !80, line: 24, type: !271, scopeLine: 25, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!303 = !DILocalVariable(name: "m", arg: 1, scope: !302, file: !80, line: 24, type: !250)
!304 = !DILocation(line: 24, column: 26, scope: !302)
!305 = !DILocalVariable(name: "v", arg: 2, scope: !302, file: !80, line: 24, type: !14)
!306 = !DILocation(line: 24, column: 39, scope: !302)
!307 = !DILocalVariable(name: "s", scope: !302, file: !80, line: 26, type: !14)
!308 = !DILocation(line: 26, column: 15, scope: !302)
!309 = !DILocation(line: 26, column: 19, scope: !302)
!310 = !DILocation(line: 27, column: 28, scope: !311)
!311 = distinct !DILexicalBlock(scope: !302, file: !80, line: 27, column: 9)
!312 = !DILocation(line: 27, column: 9, scope: !311)
!313 = !DILocation(line: 27, column: 34, scope: !311)
!314 = !DILocation(line: 27, column: 31, scope: !311)
!315 = !DILocation(line: 27, column: 9, scope: !302)
!316 = !DILocation(line: 28, column: 9, scope: !311)
!317 = !DILocation(line: 29, column: 40, scope: !302)
!318 = !DILocation(line: 29, column: 5, scope: !302)
!319 = !DILocation(line: 30, column: 1, scope: !302)
!320 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !321, file: !321, line: 2946, type: !322, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!321 = !DIFile(filename: "libvsync/vatomic/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "ff273838f95062d7181b3cf355a65f2b")
!322 = !DISubroutineType(types: !323)
!323 = !{null, !250}
!324 = !DILocalVariable(name: "a", arg: 1, scope: !320, file: !321, line: 2946, type: !250)
!325 = !DILocation(line: 2946, column: 32, scope: !320)
!326 = !DILocation(line: 2948, column: 33, scope: !320)
!327 = !DILocation(line: 2948, column: 11, scope: !320)
!328 = !DILocation(line: 2949, column: 1, scope: !320)
!329 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !321, file: !321, line: 2506, type: !330, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!330 = !DISubroutineType(types: !331)
!331 = !{!14, !250}
!332 = !DILocalVariable(name: "a", arg: 1, scope: !329, file: !321, line: 2506, type: !250)
!333 = !DILocation(line: 2506, column: 36, scope: !329)
!334 = !DILocation(line: 2508, column: 34, scope: !329)
!335 = !DILocation(line: 2508, column: 12, scope: !329)
!336 = !DILocation(line: 2508, column: 5, scope: !329)
!337 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !229, file: !229, line: 2379, type: !338, scopeLine: 2380, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!338 = !DISubroutineType(types: !339)
!339 = !{!14, !250, !14}
!340 = !DILocalVariable(name: "a", arg: 1, scope: !337, file: !229, line: 2379, type: !250)
!341 = !DILocation(line: 2379, column: 36, scope: !337)
!342 = !DILocalVariable(name: "v", arg: 2, scope: !337, file: !229, line: 2379, type: !14)
!343 = !DILocation(line: 2379, column: 49, scope: !337)
!344 = !DILocation(line: 2381, column: 5, scope: !337)
!345 = !{i64 2148183347}
!346 = !DILocalVariable(name: "tmp", scope: !337, file: !229, line: 2382, type: !14)
!347 = !DILocation(line: 2382, column: 15, scope: !337)
!348 = !DILocation(line: 2382, column: 52, scope: !337)
!349 = !DILocation(line: 2382, column: 55, scope: !337)
!350 = !DILocation(line: 2382, column: 59, scope: !337)
!351 = !DILocation(line: 2382, column: 32, scope: !337)
!352 = !DILocation(line: 2383, column: 5, scope: !337)
!353 = !{i64 2148183387}
!354 = !DILocation(line: 2384, column: 12, scope: !337)
!355 = !DILocation(line: 2384, column: 5, scope: !337)
!356 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !229, file: !229, line: 193, type: !230, scopeLine: 194, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!357 = !DILocalVariable(name: "a", arg: 1, scope: !356, file: !229, line: 193, type: !232)
!358 = !DILocation(line: 193, column: 39, scope: !356)
!359 = !DILocation(line: 195, column: 5, scope: !356)
!360 = !{i64 2148171911}
!361 = !DILocalVariable(name: "tmp", scope: !356, file: !229, line: 196, type: !14)
!362 = !DILocation(line: 196, column: 15, scope: !356)
!363 = !DILocation(line: 196, column: 49, scope: !356)
!364 = !DILocation(line: 196, column: 52, scope: !356)
!365 = !DILocation(line: 196, column: 32, scope: !356)
!366 = !DILocation(line: 197, column: 5, scope: !356)
!367 = !{i64 2148171951}
!368 = !DILocation(line: 198, column: 12, scope: !356)
!369 = !DILocation(line: 198, column: 5, scope: !356)
!370 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !321, file: !321, line: 4268, type: !371, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!371 = !DISubroutineType(types: !372)
!372 = !{!14, !232, !14}
!373 = !DILocalVariable(name: "a", arg: 1, scope: !370, file: !321, line: 4268, type: !232)
!374 = !DILocation(line: 4268, column: 44, scope: !370)
!375 = !DILocalVariable(name: "c", arg: 2, scope: !370, file: !321, line: 4268, type: !14)
!376 = !DILocation(line: 4268, column: 57, scope: !370)
!377 = !DILocalVariable(name: "cur", scope: !370, file: !321, line: 4270, type: !14)
!378 = !DILocation(line: 4270, column: 15, scope: !370)
!379 = !DILocalVariable(name: "tmp", scope: !380, file: !321, line: 4271, type: !203)
!380 = distinct !DILexicalBlock(scope: !370, file: !321, line: 4271, column: 5)
!381 = !DILocation(line: 4271, column: 5, scope: !380)
!382 = !DILocation(line: 4271, column: 5, scope: !383)
!383 = distinct !DILexicalBlock(scope: !380, file: !321, line: 4271, column: 5)
!384 = !DILocation(line: 4272, column: 9, scope: !385)
!385 = distinct !DILexicalBlock(scope: !383, file: !321, line: 4271, column: 59)
!386 = !DILocation(line: 4272, column: 9, scope: !387)
!387 = distinct !DILexicalBlock(scope: !385, file: !321, line: 4272, column: 9)
!388 = distinct !{!388, !381, !389, !196}
!389 = !DILocation(line: 4273, column: 5, scope: !380)
!390 = !DILocation(line: 4274, column: 12, scope: !370)
!391 = !DILocation(line: 4274, column: 5, scope: !370)
!392 = distinct !DISubprogram(name: "create_threads", scope: !21, file: !21, line: 91, type: !393, scopeLine: 93, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!393 = !DISubroutineType(types: !394)
!394 = !{null, !19, !5, !33, !30}
!395 = !DILocalVariable(name: "threads", arg: 1, scope: !392, file: !21, line: 91, type: !19)
!396 = !DILocation(line: 91, column: 28, scope: !392)
!397 = !DILocalVariable(name: "num_threads", arg: 2, scope: !392, file: !21, line: 91, type: !5)
!398 = !DILocation(line: 91, column: 45, scope: !392)
!399 = !DILocalVariable(name: "fun", arg: 3, scope: !392, file: !21, line: 91, type: !33)
!400 = !DILocation(line: 91, column: 71, scope: !392)
!401 = !DILocalVariable(name: "bind", arg: 4, scope: !392, file: !21, line: 92, type: !30)
!402 = !DILocation(line: 92, column: 24, scope: !392)
!403 = !DILocalVariable(name: "i", scope: !392, file: !21, line: 94, type: !5)
!404 = !DILocation(line: 94, column: 13, scope: !392)
!405 = !DILocation(line: 95, column: 12, scope: !406)
!406 = distinct !DILexicalBlock(scope: !392, file: !21, line: 95, column: 5)
!407 = !DILocation(line: 95, column: 10, scope: !406)
!408 = !DILocation(line: 95, column: 17, scope: !409)
!409 = distinct !DILexicalBlock(scope: !406, file: !21, line: 95, column: 5)
!410 = !DILocation(line: 95, column: 21, scope: !409)
!411 = !DILocation(line: 95, column: 19, scope: !409)
!412 = !DILocation(line: 95, column: 5, scope: !406)
!413 = !DILocation(line: 96, column: 40, scope: !414)
!414 = distinct !DILexicalBlock(scope: !409, file: !21, line: 95, column: 39)
!415 = !DILocation(line: 96, column: 9, scope: !414)
!416 = !DILocation(line: 96, column: 17, scope: !414)
!417 = !DILocation(line: 96, column: 20, scope: !414)
!418 = !DILocation(line: 96, column: 38, scope: !414)
!419 = !DILocation(line: 97, column: 40, scope: !414)
!420 = !DILocation(line: 97, column: 9, scope: !414)
!421 = !DILocation(line: 97, column: 17, scope: !414)
!422 = !DILocation(line: 97, column: 20, scope: !414)
!423 = !DILocation(line: 97, column: 38, scope: !414)
!424 = !DILocation(line: 98, column: 40, scope: !414)
!425 = !DILocation(line: 98, column: 9, scope: !414)
!426 = !DILocation(line: 98, column: 17, scope: !414)
!427 = !DILocation(line: 98, column: 20, scope: !414)
!428 = !DILocation(line: 98, column: 38, scope: !414)
!429 = !DILocation(line: 99, column: 25, scope: !414)
!430 = !DILocation(line: 99, column: 33, scope: !414)
!431 = !DILocation(line: 99, column: 36, scope: !414)
!432 = !DILocation(line: 99, column: 55, scope: !414)
!433 = !DILocation(line: 99, column: 63, scope: !414)
!434 = !DILocation(line: 99, column: 9, scope: !414)
!435 = !DILocation(line: 100, column: 5, scope: !414)
!436 = !DILocation(line: 95, column: 35, scope: !409)
!437 = !DILocation(line: 95, column: 5, scope: !409)
!438 = distinct !{!438, !412, !439, !196}
!439 = !DILocation(line: 100, column: 5, scope: !406)
!440 = !DILocation(line: 102, column: 1, scope: !392)
!441 = distinct !DISubprogram(name: "await_threads", scope: !21, file: !21, line: 105, type: !442, scopeLine: 106, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!442 = !DISubroutineType(types: !443)
!443 = !{null, !19, !5}
!444 = !DILocalVariable(name: "threads", arg: 1, scope: !441, file: !21, line: 105, type: !19)
!445 = !DILocation(line: 105, column: 27, scope: !441)
!446 = !DILocalVariable(name: "num_threads", arg: 2, scope: !441, file: !21, line: 105, type: !5)
!447 = !DILocation(line: 105, column: 44, scope: !441)
!448 = !DILocalVariable(name: "i", scope: !441, file: !21, line: 107, type: !5)
!449 = !DILocation(line: 107, column: 13, scope: !441)
!450 = !DILocation(line: 108, column: 12, scope: !451)
!451 = distinct !DILexicalBlock(scope: !441, file: !21, line: 108, column: 5)
!452 = !DILocation(line: 108, column: 10, scope: !451)
!453 = !DILocation(line: 108, column: 17, scope: !454)
!454 = distinct !DILexicalBlock(scope: !451, file: !21, line: 108, column: 5)
!455 = !DILocation(line: 108, column: 21, scope: !454)
!456 = !DILocation(line: 108, column: 19, scope: !454)
!457 = !DILocation(line: 108, column: 5, scope: !451)
!458 = !DILocation(line: 109, column: 22, scope: !459)
!459 = distinct !DILexicalBlock(scope: !454, file: !21, line: 108, column: 39)
!460 = !DILocation(line: 109, column: 30, scope: !459)
!461 = !DILocation(line: 109, column: 33, scope: !459)
!462 = !DILocation(line: 109, column: 9, scope: !459)
!463 = !DILocation(line: 110, column: 5, scope: !459)
!464 = !DILocation(line: 108, column: 35, scope: !454)
!465 = !DILocation(line: 108, column: 5, scope: !454)
!466 = distinct !{!466, !457, !467, !196}
!467 = !DILocation(line: 110, column: 5, scope: !451)
!468 = !DILocation(line: 111, column: 1, scope: !441)
!469 = distinct !DISubprogram(name: "common_run", scope: !21, file: !21, line: 51, type: !35, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!470 = !DILocalVariable(name: "args", arg: 1, scope: !469, file: !21, line: 51, type: !13)
!471 = !DILocation(line: 51, column: 18, scope: !469)
!472 = !DILocalVariable(name: "run_info", scope: !469, file: !21, line: 53, type: !19)
!473 = !DILocation(line: 53, column: 17, scope: !469)
!474 = !DILocation(line: 53, column: 42, scope: !469)
!475 = !DILocation(line: 55, column: 9, scope: !476)
!476 = distinct !DILexicalBlock(scope: !469, file: !21, line: 55, column: 9)
!477 = !DILocation(line: 55, column: 19, scope: !476)
!478 = !DILocation(line: 55, column: 9, scope: !469)
!479 = !DILocation(line: 56, column: 26, scope: !476)
!480 = !DILocation(line: 56, column: 36, scope: !476)
!481 = !DILocation(line: 56, column: 9, scope: !476)
!482 = !DILocation(line: 60, column: 12, scope: !469)
!483 = !DILocation(line: 60, column: 22, scope: !469)
!484 = !DILocation(line: 60, column: 38, scope: !469)
!485 = !DILocation(line: 60, column: 48, scope: !469)
!486 = !DILocation(line: 60, column: 30, scope: !469)
!487 = !DILocation(line: 60, column: 5, scope: !469)
!488 = distinct !DISubprogram(name: "set_cpu_affinity", scope: !21, file: !21, line: 69, type: !489, scopeLine: 70, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !97)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !5}
!491 = !DILocalVariable(name: "target_cpu", arg: 1, scope: !488, file: !21, line: 69, type: !5)
!492 = !DILocation(line: 69, column: 26, scope: !488)
!493 = !DILocation(line: 86, column: 5, scope: !488)
!494 = !DILocation(line: 86, column: 5, scope: !495)
!495 = distinct !DILexicalBlock(scope: !488, file: !21, line: 86, column: 5)
!496 = !DILocation(line: 86, column: 5, scope: !497)
!497 = distinct !DILexicalBlock(scope: !495, file: !21, line: 86, column: 5)
!498 = !DILocation(line: 86, column: 5, scope: !499)
!499 = distinct !DILexicalBlock(scope: !497, file: !21, line: 86, column: 5)
!500 = !DILocation(line: 88, column: 1, scope: !488)
