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
@__PRETTY_FUNCTION__.__once_verification_cb = private unnamed_addr constant [37 x i8] c"void *__once_verification_cb(void *)\00", align 1, !dbg !52
@.str.2 = private unnamed_addr constant [9 x i8] c"tid != 0\00", align 1, !dbg !58
@__PRETTY_FUNCTION__.run = private unnamed_addr constant [18 x i8] c"void *run(void *)\00", align 1, !dbg !63
@.str.3 = private unnamed_addr constant [30 x i8] c"tid == (vsize_t)(vuintptr_t)r\00", align 1, !dbg !68
@.str.4 = private unnamed_addr constant [16 x i8] c"g_winner == tid\00", align 1, !dbg !73
@.str.5 = private unnamed_addr constant [16 x i8] c"g_winner != tid\00", align 1, !dbg !78
@signal = internal global %struct.vatomic32_s zeroinitializer, align 4, !dbg !80

; Function Attrs: noinline nounwind optnone
define dso_local ptr @__once_verification_cb(ptr noundef %0) #0 !dbg !98 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !100, !DIExpression(), !101)
  %3 = load ptr, ptr %2, align 4, !dbg !102
  %4 = ptrtoint ptr %3 to i32, !dbg !103
  store i32 %4, ptr @g_winner, align 4, !dbg !104
  %5 = load i32, ptr @g_winner, align 4, !dbg !105
  %6 = icmp ne i32 %5, 0, !dbg !105
  br i1 %6, label %7, label %8, !dbg !108

7:                                                ; preds = %1
  br label %9, !dbg !108

8:                                                ; preds = %1
  call void @__assert_fail(ptr noundef @.str, ptr noundef @.str.1, i32 noundef 21, ptr noundef @__PRETTY_FUNCTION__.__once_verification_cb) #5, !dbg !105
  unreachable, !dbg !105

9:                                                ; preds = %7
  %10 = load ptr, ptr %2, align 4, !dbg !109
  ret ptr %10, !dbg !110
}

; Function Attrs: cold noreturn nounwind
declare void @__assert_fail(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #1

; Function Attrs: noinline nounwind optnone
define dso_local ptr @run(ptr noundef %0) #0 !dbg !111 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !112, !DIExpression(), !113)
    #dbg_declare(ptr %3, !114, !DIExpression(), !115)
  %5 = load ptr, ptr %2, align 4, !dbg !116
  %6 = ptrtoint ptr %5 to i32, !dbg !117
  %7 = add i32 %6, 1, !dbg !118
  store i32 %7, ptr %3, align 4, !dbg !115
  %8 = load i32, ptr %3, align 4, !dbg !119
  %9 = icmp ne i32 %8, 0, !dbg !119
  br i1 %9, label %10, label %11, !dbg !122

10:                                               ; preds = %1
  br label %12, !dbg !122

11:                                               ; preds = %1
  call void @__assert_fail(ptr noundef @.str.2, ptr noundef @.str.1, i32 noundef 29, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !119
  unreachable, !dbg !119

12:                                               ; preds = %10
    #dbg_declare(ptr %4, !123, !DIExpression(), !124)
  %13 = load i32, ptr %3, align 4, !dbg !125
  %14 = inttoptr i32 %13 to ptr, !dbg !126
  %15 = call ptr @vonce_call(ptr noundef @g_once, ptr noundef @__once_verification_cb, ptr noundef %14), !dbg !127
  store ptr %15, ptr %4, align 4, !dbg !124
  %16 = load ptr, ptr %4, align 4, !dbg !128
  %17 = icmp ne ptr %16, null, !dbg !130
  br i1 %17, label %18, label %32, !dbg !131

18:                                               ; preds = %12
  %19 = load i32, ptr %3, align 4, !dbg !132
  %20 = load ptr, ptr %4, align 4, !dbg !132
  %21 = ptrtoint ptr %20 to i32, !dbg !132
  %22 = icmp eq i32 %19, %21, !dbg !132
  br i1 %22, label %23, label %24, !dbg !136

23:                                               ; preds = %18
  br label %25, !dbg !136

24:                                               ; preds = %18
  call void @__assert_fail(ptr noundef @.str.3, ptr noundef @.str.1, i32 noundef 36, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !132
  unreachable, !dbg !132

25:                                               ; preds = %23
  %26 = load i32, ptr @g_winner, align 4, !dbg !137
  %27 = load i32, ptr %3, align 4, !dbg !137
  %28 = icmp eq i32 %26, %27, !dbg !137
  br i1 %28, label %29, label %30, !dbg !140

29:                                               ; preds = %25
  br label %31, !dbg !140

30:                                               ; preds = %25
  call void @__assert_fail(ptr noundef @.str.4, ptr noundef @.str.1, i32 noundef 37, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !137
  unreachable, !dbg !137

31:                                               ; preds = %29
  br label %39, !dbg !141

32:                                               ; preds = %12
  %33 = load i32, ptr @g_winner, align 4, !dbg !142
  %34 = load i32, ptr %3, align 4, !dbg !142
  %35 = icmp ne i32 %33, %34, !dbg !142
  br i1 %35, label %36, label %37, !dbg !146

36:                                               ; preds = %32
  br label %38, !dbg !146

37:                                               ; preds = %32
  call void @__assert_fail(ptr noundef @.str.5, ptr noundef @.str.1, i32 noundef 40, ptr noundef @__PRETTY_FUNCTION__.run) #5, !dbg !142
  unreachable, !dbg !142

38:                                               ; preds = %36
  br label %39

39:                                               ; preds = %38, %31
  ret ptr null, !dbg !147
}

; Function Attrs: noinline nounwind optnone
define internal ptr @vonce_call(ptr noundef %0, ptr noundef %1, ptr noundef %2) #0 !dbg !148 {
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  %6 = alloca ptr, align 4
  %7 = alloca ptr, align 4
  %8 = alloca ptr, align 4
  %9 = alloca i32, align 4
  store ptr %0, ptr %5, align 4
    #dbg_declare(ptr %5, !153, !DIExpression(), !154)
  store ptr %1, ptr %6, align 4
    #dbg_declare(ptr %6, !155, !DIExpression(), !156)
  store ptr %2, ptr %7, align 4
    #dbg_declare(ptr %7, !157, !DIExpression(), !158)
    #dbg_declare(ptr %8, !159, !DIExpression(), !160)
  store ptr null, ptr %8, align 4, !dbg !160
    #dbg_declare(ptr %9, !161, !DIExpression(), !162)
  store i32 0, ptr %9, align 4, !dbg !162
  %10 = load ptr, ptr %5, align 4, !dbg !163
  %11 = call i32 @vatomic32_read_acq(ptr noundef %10), !dbg !165
  %12 = icmp eq i32 %11, 2, !dbg !166
  br i1 %12, label %13, label %14, !dbg !167

13:                                               ; preds = %3
  store ptr null, ptr %4, align 4, !dbg !168
  br label %35, !dbg !168

14:                                               ; preds = %3
  %15 = load ptr, ptr %5, align 4, !dbg !170
  %16 = call i32 @vatomic32_cmpxchg_acq(ptr noundef %15, i32 noundef 0, i32 noundef 1), !dbg !171
  store i32 %16, ptr %9, align 4, !dbg !172
  %17 = load i32, ptr %9, align 4, !dbg !173
  %18 = icmp eq i32 %17, 0, !dbg !175
  br i1 %18, label %19, label %25, !dbg !176

19:                                               ; preds = %14
  %20 = load ptr, ptr %7, align 4, !dbg !177
  %21 = call ptr @__once_verification_cb(ptr noundef %20), !dbg !179
  store ptr %21, ptr %8, align 4, !dbg !180
  %22 = load ptr, ptr %5, align 4, !dbg !181
  call void @vatomic32_write_rel(ptr noundef %22, i32 noundef 2), !dbg !182
  %23 = load ptr, ptr %5, align 4, !dbg !183
  call void @vfutex_wake(ptr noundef %23, i32 noundef 2147483647), !dbg !184
  %24 = load ptr, ptr %8, align 4, !dbg !185
  store ptr %24, ptr %4, align 4, !dbg !186
  br label %35, !dbg !186

25:                                               ; preds = %14
  br label %26, !dbg !187

26:                                               ; preds = %29, %25
  %27 = load i32, ptr %9, align 4, !dbg !188
  %28 = icmp eq i32 %27, 1, !dbg !189
  br i1 %28, label %29, label %33, !dbg !187

29:                                               ; preds = %26
  %30 = load ptr, ptr %5, align 4, !dbg !190
  call void @vfutex_wait(ptr noundef %30, i32 noundef 1), !dbg !192
  %31 = load ptr, ptr %5, align 4, !dbg !193
  %32 = call i32 @vatomic32_read_acq(ptr noundef %31), !dbg !194
  store i32 %32, ptr %9, align 4, !dbg !195
  br label %26, !dbg !187, !llvm.loop !196

33:                                               ; preds = %26
  %34 = load ptr, ptr %8, align 4, !dbg !199
  store ptr %34, ptr %4, align 4, !dbg !200
  br label %35, !dbg !200

35:                                               ; preds = %33, %19, %13
  %36 = load ptr, ptr %4, align 4, !dbg !201
  ret ptr %36, !dbg !201
}

; Function Attrs: noinline nounwind optnone
define dso_local i32 @main() #0 !dbg !202 {
  %1 = alloca i32, align 4
  store i32 0, ptr %1, align 4
  call void @launch_threads(i32 noundef 4, ptr noundef @run), !dbg !206
  ret i32 0, !dbg !207
}

; Function Attrs: noinline nounwind optnone
define internal void @launch_threads(i32 noundef %0, ptr noundef %1) #0 !dbg !208 {
  %3 = alloca i32, align 4
  %4 = alloca ptr, align 4
  %5 = alloca ptr, align 4
  store i32 %0, ptr %3, align 4
    #dbg_declare(ptr %3, !211, !DIExpression(), !212)
  store ptr %1, ptr %4, align 4
    #dbg_declare(ptr %4, !213, !DIExpression(), !214)
    #dbg_declare(ptr %5, !215, !DIExpression(), !216)
  %6 = load i32, ptr %3, align 4, !dbg !217
  %7 = mul i32 16, %6, !dbg !218
  %8 = call noalias ptr @malloc(i32 noundef %7) #6, !dbg !219
  store ptr %8, ptr %5, align 4, !dbg !216
  %9 = load ptr, ptr %5, align 4, !dbg !220
  %10 = load i32, ptr %3, align 4, !dbg !221
  %11 = load ptr, ptr %4, align 4, !dbg !222
  call void @create_threads(ptr noundef %9, i32 noundef %10, ptr noundef %11, i1 noundef zeroext true), !dbg !223
  %12 = load ptr, ptr %5, align 4, !dbg !224
  %13 = load i32, ptr %3, align 4, !dbg !225
  call void @await_threads(ptr noundef %12, i32 noundef %13), !dbg !226
  %14 = load ptr, ptr %5, align 4, !dbg !227
  call void @free(ptr noundef %14) #7, !dbg !228
  ret void, !dbg !229
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_acq(ptr noundef %0) #0 !dbg !230 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !235, !DIExpression(), !236)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !237, !srcloc !238
    #dbg_declare(ptr %3, !239, !DIExpression(), !240)
  %5 = load ptr, ptr %2, align 4, !dbg !241
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !242
  %7 = load atomic i32, ptr %6 acquire, align 4, !dbg !243
  store i32 %7, ptr %4, align 4, !dbg !243
  %8 = load i32, ptr %4, align 4, !dbg !243
  store i32 %8, ptr %3, align 4, !dbg !240
  call void asm sideeffect "", "~{memory}"() #7, !dbg !244, !srcloc !245
  %9 = load i32, ptr %3, align 4, !dbg !246
  ret i32 %9, !dbg !247
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_cmpxchg_acq(ptr noundef %0, i32 noundef %1, i32 noundef %2) #0 !dbg !248 {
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
  call void @vatomic32_inc_rel(ptr noundef @signal), !dbg !291
  ret void, !dbg !292
}

; Function Attrs: noinline nounwind optnone
define internal void @vfutex_wait(ptr noundef %0, i32 noundef %1) #0 !dbg !293 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !294, !DIExpression(), !295)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !296, !DIExpression(), !297)
    #dbg_declare(ptr %5, !298, !DIExpression(), !299)
  %6 = call i32 @vatomic32_read_acq(ptr noundef @signal), !dbg !300
  store i32 %6, ptr %5, align 4, !dbg !299
  %7 = load ptr, ptr %3, align 4, !dbg !301
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !303
  %9 = load i32, ptr %4, align 4, !dbg !304
  %10 = icmp ne i32 %8, %9, !dbg !305
  br i1 %10, label %11, label %12, !dbg !306

11:                                               ; preds = %2
  br label %15, !dbg !307

12:                                               ; preds = %2
  %13 = load i32, ptr %5, align 4, !dbg !308
  %14 = call i32 @vatomic32_await_neq_rlx(ptr noundef @signal, i32 noundef %13), !dbg !309
  br label %15, !dbg !310

15:                                               ; preds = %12, %11
  ret void, !dbg !310
}

; Function Attrs: noinline nounwind optnone
define internal void @vatomic32_inc_rel(ptr noundef %0) #0 !dbg !311 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !315, !DIExpression(), !316)
  %3 = load ptr, ptr %2, align 4, !dbg !317
  %4 = call i32 @vatomic32_get_inc_rel(ptr noundef %3), !dbg !318
  ret void, !dbg !319
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_inc_rel(ptr noundef %0) #0 !dbg !320 {
  %2 = alloca ptr, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !321, !DIExpression(), !322)
  %3 = load ptr, ptr %2, align 4, !dbg !323
  %4 = call i32 @vatomic32_get_add_rel(ptr noundef %3, i32 noundef 1), !dbg !324
  ret i32 %4, !dbg !325
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_get_add_rel(ptr noundef %0, i32 noundef %1) #0 !dbg !326 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  %6 = alloca i32, align 4
  %7 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !329, !DIExpression(), !330)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !331, !DIExpression(), !332)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !333, !srcloc !334
    #dbg_declare(ptr %5, !335, !DIExpression(), !336)
  %8 = load ptr, ptr %3, align 4, !dbg !337
  %9 = getelementptr inbounds %struct.vatomic32_s, ptr %8, i32 0, i32 0, !dbg !338
  %10 = load i32, ptr %4, align 4, !dbg !339
  store i32 %10, ptr %6, align 4, !dbg !340
  %11 = load i32, ptr %6, align 4, !dbg !340
  %12 = atomicrmw add ptr %9, i32 %11 release, align 4, !dbg !340
  store i32 %12, ptr %7, align 4, !dbg !340
  %13 = load i32, ptr %7, align 4, !dbg !340
  store i32 %13, ptr %5, align 4, !dbg !336
  call void asm sideeffect "", "~{memory}"() #7, !dbg !341, !srcloc !342
  %14 = load i32, ptr %5, align 4, !dbg !343
  ret i32 %14, !dbg !344
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_read_rlx(ptr noundef %0) #0 !dbg !345 {
  %2 = alloca ptr, align 4
  %3 = alloca i32, align 4
  %4 = alloca i32, align 4
  store ptr %0, ptr %2, align 4
    #dbg_declare(ptr %2, !346, !DIExpression(), !347)
  call void asm sideeffect "", "~{memory}"() #7, !dbg !348, !srcloc !349
    #dbg_declare(ptr %3, !350, !DIExpression(), !351)
  %5 = load ptr, ptr %2, align 4, !dbg !352
  %6 = getelementptr inbounds %struct.vatomic32_s, ptr %5, i32 0, i32 0, !dbg !353
  %7 = load atomic i32, ptr %6 monotonic, align 4, !dbg !354
  store i32 %7, ptr %4, align 4, !dbg !354
  %8 = load i32, ptr %4, align 4, !dbg !354
  store i32 %8, ptr %3, align 4, !dbg !351
  call void asm sideeffect "", "~{memory}"() #7, !dbg !355, !srcloc !356
  %9 = load i32, ptr %3, align 4, !dbg !357
  ret i32 %9, !dbg !358
}

; Function Attrs: noinline nounwind optnone
define internal i32 @vatomic32_await_neq_rlx(ptr noundef %0, i32 noundef %1) #0 !dbg !359 {
  %3 = alloca ptr, align 4
  %4 = alloca i32, align 4
  %5 = alloca i32, align 4
  store ptr %0, ptr %3, align 4
    #dbg_declare(ptr %3, !360, !DIExpression(), !361)
  store i32 %1, ptr %4, align 4
    #dbg_declare(ptr %4, !362, !DIExpression(), !363)
    #dbg_declare(ptr %5, !364, !DIExpression(), !365)
  store i32 0, ptr %5, align 4, !dbg !365
  call void @verification_loop_begin(), !dbg !366
  br label %6, !dbg !366

6:                                                ; preds = %20, %2
  call void @verification_spin_start(), !dbg !368
  %7 = load ptr, ptr %3, align 4, !dbg !368
  %8 = call i32 @vatomic32_read_rlx(ptr noundef %7), !dbg !368
  store i32 %8, ptr %5, align 4, !dbg !368
  %9 = load i32, ptr %5, align 4, !dbg !368
  %10 = load i32, ptr %4, align 4, !dbg !368
  %11 = icmp eq i32 %9, %10, !dbg !368
  br i1 %11, label %12, label %13, !dbg !368

12:                                               ; preds = %6
  br label %14, !dbg !368

13:                                               ; preds = %6
  call void @verification_spin_end(i32 noundef 1), !dbg !368
  br label %14, !dbg !368

14:                                               ; preds = %13, %12
  %15 = phi i32 [ 1, %12 ], [ 0, %13 ], !dbg !368
  %16 = icmp ne i32 %15, 0, !dbg !366
  br i1 %16, label %17, label %21, !dbg !366

17:                                               ; preds = %14
  br label %18, !dbg !370

18:                                               ; preds = %17
  br label %19, !dbg !372

19:                                               ; preds = %18
  br label %20, !dbg !374

20:                                               ; preds = %19
  call void @verification_spin_end(i32 noundef 0), !dbg !368
  br label %6, !dbg !368, !llvm.loop !375

21:                                               ; preds = %14
  %22 = load i32, ptr %5, align 4, !dbg !377
  ret i32 %22, !dbg !378
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_loop_begin() #0 !dbg !379 {
  ret void, !dbg !383
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_start() #0 !dbg !384 {
  ret void, !dbg !385
}

; Function Attrs: noinline nounwind optnone
define internal void @verification_spin_end(i32 noundef %0) #0 !dbg !386 {
  %2 = alloca i32, align 4
  store i32 %0, ptr %2, align 4
    #dbg_declare(ptr %2, !389, !DIExpression(), !390)
  ret void, !dbg !391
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
!llvm.module.flags = !{!90, !91, !92, !93, !94, !95, !96}
!llvm.ident = !{!97}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "g_once", scope: !2, file: !40, line: 14, type: !88, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Debian clang version 19.1.7 (3+b1)", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !37, splitDebugInlining: false, nameTableKind: None)
!3 = !DIFile(filename: "/opt/libvsync/verify/thread/once.c", directory: "/opt/dat3m", checksumkind: CSK_MD5, checksum: "79cb10f8380c2a971a8caec73b5bca7c")
!4 = !{!5, !10, !13, !14, !19}
!5 = !DIDerivedType(tag: DW_TAG_typedef, name: "vsize_t", file: !6, line: 43, baseType: !7)
!6 = !DIFile(filename: "libvsync/include/vsync/vtypes.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "aaa1f2b109e421984c5d277d9f20f032")
!7 = !DIDerivedType(tag: DW_TAG_typedef, name: "size_t", file: !8, line: 18, baseType: !9)
!8 = !DIFile(filename: "/usr/lib/llvm-19/lib/clang/19/include/__stddef_size_t.h", directory: "", checksumkind: CSK_MD5, checksum: "2c44e821a2b1951cde2eb0fb2e656867")
!9 = !DIBasicType(name: "unsigned int", size: 32, encoding: DW_ATE_unsigned)
!10 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuintptr_t", file: !6, line: 37, baseType: !11)
!11 = !DIDerivedType(tag: DW_TAG_typedef, name: "uintptr_t", file: !12, line: 85, baseType: !9)
!12 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/stdint.h", directory: "", checksumkind: CSK_MD5, checksum: "a010b332c1b55b6d664dc31f0502baaf")
!13 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 32)
!14 = !DIDerivedType(tag: DW_TAG_typedef, name: "vuint32_t", file: !6, line: 35, baseType: !15)
!15 = !DIDerivedType(tag: DW_TAG_typedef, name: "uint32_t", file: !16, line: 26, baseType: !17)
!16 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/stdint-uintn.h", directory: "", checksumkind: CSK_MD5, checksum: "006a4d9ce94ea5734db820ef3fdd4790")
!17 = !DIDerivedType(tag: DW_TAG_typedef, name: "__uint32_t", file: !18, line: 42, baseType: !9)
!18 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/types.h", directory: "", checksumkind: CSK_MD5, checksum: "0737a53e1b85eab0e0ba9675962d13f4")
!19 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !20, size: 32)
!20 = !DIDerivedType(tag: DW_TAG_typedef, name: "run_info_t", file: !21, line: 43, baseType: !22)
!21 = !DIFile(filename: "libvsync/include/test/thread_launcher.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "b7c601797d1d7d211334c35f1a4903ac")
!22 = distinct !DICompositeType(tag: DW_TAG_structure_type, file: !21, line: 38, size: 128, elements: !23)
!23 = !{!24, !28, !29, !32}
!24 = !DIDerivedType(tag: DW_TAG_member, name: "t", scope: !22, file: !21, line: 39, baseType: !25, size: 32)
!25 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !26, line: 27, baseType: !27)
!26 = !DIFile(filename: "/usr/arm-linux-gnueabihf/include/bits/pthreadtypes.h", directory: "", checksumkind: CSK_MD5, checksum: "8e06fe5d0f3f3d4ee6a7a8929dd2b809")
!27 = !DIBasicType(name: "unsigned long", size: 32, encoding: DW_ATE_unsigned)
!28 = !DIDerivedType(tag: DW_TAG_member, name: "id", scope: !22, file: !21, line: 40, baseType: !5, size: 32, offset: 32)
!29 = !DIDerivedType(tag: DW_TAG_member, name: "assign_me_to_core", scope: !22, file: !21, line: 41, baseType: !30, size: 8, offset: 64)
!30 = !DIDerivedType(tag: DW_TAG_typedef, name: "vbool_t", file: !6, line: 44, baseType: !31)
!31 = !DIBasicType(name: "_Bool", size: 8, encoding: DW_ATE_boolean)
!32 = !DIDerivedType(tag: DW_TAG_member, name: "run_fun", scope: !22, file: !21, line: 42, baseType: !33, size: 32, offset: 96)
!33 = !DIDerivedType(tag: DW_TAG_typedef, name: "thread_fun_t", file: !21, line: 35, baseType: !34)
!34 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !35, size: 32)
!35 = !DISubroutineType(types: !36)
!36 = !{!13, !13}
!37 = !{!0, !38, !41, !47, !52, !58, !63, !68, !73, !78, !80}
!38 = !DIGlobalVariableExpression(var: !39, expr: !DIExpression())
!39 = distinct !DIGlobalVariable(name: "g_winner", scope: !2, file: !40, line: 15, type: !5, isLocal: false, isDefinition: true)
!40 = !DIFile(filename: "libvsync/verify/thread/once.c", directory: "/opt", checksumkind: CSK_MD5, checksum: "79cb10f8380c2a971a8caec73b5bca7c")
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
!54 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 296, elements: !56)
!55 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !44)
!56 = !{!57}
!57 = !DISubrange(count: 37)
!58 = !DIGlobalVariableExpression(var: !59, expr: !DIExpression())
!59 = distinct !DIGlobalVariable(scope: null, file: !40, line: 29, type: !60, isLocal: true, isDefinition: true)
!60 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 72, elements: !61)
!61 = !{!62}
!62 = !DISubrange(count: 9)
!63 = !DIGlobalVariableExpression(var: !64, expr: !DIExpression())
!64 = distinct !DIGlobalVariable(scope: null, file: !40, line: 29, type: !65, isLocal: true, isDefinition: true)
!65 = !DICompositeType(tag: DW_TAG_array_type, baseType: !55, size: 144, elements: !66)
!66 = !{!67}
!67 = !DISubrange(count: 18)
!68 = !DIGlobalVariableExpression(var: !69, expr: !DIExpression())
!69 = distinct !DIGlobalVariable(scope: null, file: !40, line: 36, type: !70, isLocal: true, isDefinition: true)
!70 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 240, elements: !71)
!71 = !{!72}
!72 = !DISubrange(count: 30)
!73 = !DIGlobalVariableExpression(var: !74, expr: !DIExpression())
!74 = distinct !DIGlobalVariable(scope: null, file: !40, line: 37, type: !75, isLocal: true, isDefinition: true)
!75 = !DICompositeType(tag: DW_TAG_array_type, baseType: !44, size: 128, elements: !76)
!76 = !{!77}
!77 = !DISubrange(count: 16)
!78 = !DIGlobalVariableExpression(var: !79, expr: !DIExpression())
!79 = distinct !DIGlobalVariable(scope: null, file: !40, line: 40, type: !75, isLocal: true, isDefinition: true)
!80 = !DIGlobalVariableExpression(var: !81, expr: !DIExpression())
!81 = distinct !DIGlobalVariable(name: "signal", scope: !2, file: !82, line: 22, type: !83, isLocal: true, isDefinition: true)
!82 = !DIFile(filename: "libvsync/include/vsync/thread/internal/futex.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "9c9107207a10dd4ce4ed05f08835e0d8")
!83 = !DIDerivedType(tag: DW_TAG_typedef, name: "vatomic32_t", file: !84, line: 35, baseType: !85)
!84 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/types.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "4649bfff29481cecec17d9044409fd19")
!85 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "vatomic32_s", file: !84, line: 33, size: 32, align: 32, elements: !86)
!86 = !{!87}
!87 = !DIDerivedType(tag: DW_TAG_member, name: "_v", scope: !85, file: !84, line: 34, baseType: !14, size: 32)
!88 = !DIDerivedType(tag: DW_TAG_typedef, name: "vonce_t", file: !89, line: 24, baseType: !83)
!89 = !DIFile(filename: "libvsync/include/vsync/thread/once.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "427d44985bd96d510bfcbcfa1d87ba58")
!90 = !{i32 7, !"Dwarf Version", i32 5}
!91 = !{i32 2, !"Debug Info Version", i32 3}
!92 = !{i32 1, !"wchar_size", i32 4}
!93 = !{i32 1, !"min_enum_size", i32 4}
!94 = !{i32 8, !"PIC Level", i32 2}
!95 = !{i32 7, !"PIE Level", i32 2}
!96 = !{i32 7, !"frame-pointer", i32 2}
!97 = !{!"Debian clang version 19.1.7 (3+b1)"}
!98 = distinct !DISubprogram(name: "__once_verification_cb", scope: !40, file: !40, line: 18, type: !35, scopeLine: 19, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !99)
!99 = !{}
!100 = !DILocalVariable(name: "arg", arg: 1, scope: !98, file: !40, line: 18, type: !13)
!101 = !DILocation(line: 18, column: 30, scope: !98)
!102 = !DILocation(line: 20, column: 37, scope: !98)
!103 = !DILocation(line: 20, column: 25, scope: !98)
!104 = !DILocation(line: 20, column: 14, scope: !98)
!105 = !DILocation(line: 21, column: 5, scope: !106)
!106 = distinct !DILexicalBlock(scope: !107, file: !40, line: 21, column: 5)
!107 = distinct !DILexicalBlock(scope: !98, file: !40, line: 21, column: 5)
!108 = !DILocation(line: 21, column: 5, scope: !107)
!109 = !DILocation(line: 22, column: 12, scope: !98)
!110 = !DILocation(line: 22, column: 5, scope: !98)
!111 = distinct !DISubprogram(name: "run", scope: !40, file: !40, line: 26, type: !35, scopeLine: 27, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !99)
!112 = !DILocalVariable(name: "arg", arg: 1, scope: !111, file: !40, line: 26, type: !13)
!113 = !DILocation(line: 26, column: 11, scope: !111)
!114 = !DILocalVariable(name: "tid", scope: !111, file: !40, line: 28, type: !5)
!115 = !DILocation(line: 28, column: 13, scope: !111)
!116 = !DILocation(line: 28, column: 41, scope: !111)
!117 = !DILocation(line: 28, column: 29, scope: !111)
!118 = !DILocation(line: 28, column: 46, scope: !111)
!119 = !DILocation(line: 29, column: 5, scope: !120)
!120 = distinct !DILexicalBlock(scope: !121, file: !40, line: 29, column: 5)
!121 = distinct !DILexicalBlock(scope: !111, file: !40, line: 29, column: 5)
!122 = !DILocation(line: 29, column: 5, scope: !121)
!123 = !DILocalVariable(name: "r", scope: !111, file: !40, line: 31, type: !13)
!124 = !DILocation(line: 31, column: 11, scope: !111)
!125 = !DILocation(line: 32, column: 73, scope: !111)
!126 = !DILocation(line: 32, column: 53, scope: !111)
!127 = !DILocation(line: 32, column: 9, scope: !111)
!128 = !DILocation(line: 34, column: 9, scope: !129)
!129 = distinct !DILexicalBlock(scope: !111, file: !40, line: 34, column: 9)
!130 = !DILocation(line: 34, column: 11, scope: !129)
!131 = !DILocation(line: 34, column: 9, scope: !111)
!132 = !DILocation(line: 36, column: 9, scope: !133)
!133 = distinct !DILexicalBlock(scope: !134, file: !40, line: 36, column: 9)
!134 = distinct !DILexicalBlock(scope: !135, file: !40, line: 36, column: 9)
!135 = distinct !DILexicalBlock(scope: !129, file: !40, line: 34, column: 20)
!136 = !DILocation(line: 36, column: 9, scope: !134)
!137 = !DILocation(line: 37, column: 9, scope: !138)
!138 = distinct !DILexicalBlock(scope: !139, file: !40, line: 37, column: 9)
!139 = distinct !DILexicalBlock(scope: !135, file: !40, line: 37, column: 9)
!140 = !DILocation(line: 37, column: 9, scope: !139)
!141 = !DILocation(line: 38, column: 5, scope: !135)
!142 = !DILocation(line: 40, column: 9, scope: !143)
!143 = distinct !DILexicalBlock(scope: !144, file: !40, line: 40, column: 9)
!144 = distinct !DILexicalBlock(scope: !145, file: !40, line: 40, column: 9)
!145 = distinct !DILexicalBlock(scope: !129, file: !40, line: 38, column: 12)
!146 = !DILocation(line: 40, column: 9, scope: !144)
!147 = !DILocation(line: 42, column: 5, scope: !111)
!148 = distinct !DISubprogram(name: "vonce_call", scope: !89, file: !89, line: 51, type: !149, scopeLine: 52, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!149 = !DISubroutineType(types: !150)
!150 = !{!13, !151, !152, !13}
!151 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !88, size: 32)
!152 = !DIDerivedType(tag: DW_TAG_typedef, name: "vonce_cb", file: !89, line: 32, baseType: !34)
!153 = !DILocalVariable(name: "o", arg: 1, scope: !148, file: !89, line: 51, type: !151)
!154 = !DILocation(line: 51, column: 21, scope: !148)
!155 = !DILocalVariable(name: "cb", arg: 2, scope: !148, file: !89, line: 51, type: !152)
!156 = !DILocation(line: 51, column: 33, scope: !148)
!157 = !DILocalVariable(name: "arg", arg: 3, scope: !148, file: !89, line: 51, type: !13)
!158 = !DILocation(line: 51, column: 43, scope: !148)
!159 = !DILocalVariable(name: "ret", scope: !148, file: !89, line: 53, type: !13)
!160 = !DILocation(line: 53, column: 11, scope: !148)
!161 = !DILocalVariable(name: "state", scope: !148, file: !89, line: 54, type: !14)
!162 = !DILocation(line: 54, column: 15, scope: !148)
!163 = !DILocation(line: 56, column: 28, scope: !164)
!164 = distinct !DILexicalBlock(scope: !148, file: !89, line: 56, column: 9)
!165 = !DILocation(line: 56, column: 9, scope: !164)
!166 = !DILocation(line: 56, column: 31, scope: !164)
!167 = !DILocation(line: 56, column: 9, scope: !148)
!168 = !DILocation(line: 57, column: 9, scope: !169)
!169 = distinct !DILexicalBlock(scope: !164, file: !89, line: 56, column: 46)
!170 = !DILocation(line: 60, column: 35, scope: !148)
!171 = !DILocation(line: 60, column: 13, scope: !148)
!172 = !DILocation(line: 60, column: 11, scope: !148)
!173 = !DILocation(line: 61, column: 9, scope: !174)
!174 = distinct !DILexicalBlock(scope: !148, file: !89, line: 61, column: 9)
!175 = !DILocation(line: 61, column: 15, scope: !174)
!176 = !DILocation(line: 61, column: 9, scope: !148)
!177 = !DILocation(line: 63, column: 38, scope: !178)
!178 = distinct !DILexicalBlock(scope: !174, file: !89, line: 61, column: 30)
!179 = !DILocation(line: 63, column: 15, scope: !178)
!180 = !DILocation(line: 63, column: 13, scope: !178)
!181 = !DILocation(line: 67, column: 29, scope: !178)
!182 = !DILocation(line: 67, column: 9, scope: !178)
!183 = !DILocation(line: 68, column: 21, scope: !178)
!184 = !DILocation(line: 68, column: 9, scope: !178)
!185 = !DILocation(line: 69, column: 16, scope: !178)
!186 = !DILocation(line: 69, column: 9, scope: !178)
!187 = !DILocation(line: 72, column: 5, scope: !148)
!188 = !DILocation(line: 72, column: 12, scope: !148)
!189 = !DILocation(line: 72, column: 18, scope: !148)
!190 = !DILocation(line: 73, column: 21, scope: !191)
!191 = distinct !DILexicalBlock(scope: !148, file: !89, line: 72, column: 33)
!192 = !DILocation(line: 73, column: 9, scope: !191)
!193 = !DILocation(line: 74, column: 36, scope: !191)
!194 = !DILocation(line: 74, column: 17, scope: !191)
!195 = !DILocation(line: 74, column: 15, scope: !191)
!196 = distinct !{!196, !187, !197, !198}
!197 = !DILocation(line: 75, column: 5, scope: !148)
!198 = !{!"llvm.loop.mustprogress"}
!199 = !DILocation(line: 76, column: 12, scope: !148)
!200 = !DILocation(line: 76, column: 5, scope: !148)
!201 = !DILocation(line: 77, column: 1, scope: !148)
!202 = distinct !DISubprogram(name: "main", scope: !40, file: !40, line: 46, type: !203, scopeLine: 47, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2)
!203 = !DISubroutineType(types: !204)
!204 = !{!205}
!205 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!206 = !DILocation(line: 48, column: 5, scope: !202)
!207 = !DILocation(line: 49, column: 5, scope: !202)
!208 = distinct !DISubprogram(name: "launch_threads", scope: !21, file: !21, line: 116, type: !209, scopeLine: 117, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!209 = !DISubroutineType(types: !210)
!210 = !{null, !5, !33}
!211 = !DILocalVariable(name: "thread_count", arg: 1, scope: !208, file: !21, line: 116, type: !5)
!212 = !DILocation(line: 116, column: 24, scope: !208)
!213 = !DILocalVariable(name: "fun", arg: 2, scope: !208, file: !21, line: 116, type: !33)
!214 = !DILocation(line: 116, column: 51, scope: !208)
!215 = !DILocalVariable(name: "threads", scope: !208, file: !21, line: 118, type: !19)
!216 = !DILocation(line: 118, column: 17, scope: !208)
!217 = !DILocation(line: 118, column: 55, scope: !208)
!218 = !DILocation(line: 118, column: 53, scope: !208)
!219 = !DILocation(line: 118, column: 27, scope: !208)
!220 = !DILocation(line: 120, column: 20, scope: !208)
!221 = !DILocation(line: 120, column: 29, scope: !208)
!222 = !DILocation(line: 120, column: 43, scope: !208)
!223 = !DILocation(line: 120, column: 5, scope: !208)
!224 = !DILocation(line: 122, column: 19, scope: !208)
!225 = !DILocation(line: 122, column: 28, scope: !208)
!226 = !DILocation(line: 122, column: 5, scope: !208)
!227 = !DILocation(line: 124, column: 10, scope: !208)
!228 = !DILocation(line: 124, column: 5, scope: !208)
!229 = !DILocation(line: 125, column: 1, scope: !208)
!230 = distinct !DISubprogram(name: "vatomic32_read_acq", scope: !231, file: !231, line: 186, type: !232, scopeLine: 187, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!231 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/builtins.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "e869ed6c255b7830945962ef2e0d4533")
!232 = !DISubroutineType(types: !233)
!233 = !{!14, !234}
!234 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !83, size: 32)
!235 = !DILocalVariable(name: "a", arg: 1, scope: !230, file: !231, line: 186, type: !234)
!236 = !DILocation(line: 186, column: 33, scope: !230)
!237 = !DILocation(line: 188, column: 5, scope: !230)
!238 = !{i64 2148167030}
!239 = !DILocalVariable(name: "tmp", scope: !230, file: !231, line: 189, type: !14)
!240 = !DILocation(line: 189, column: 15, scope: !230)
!241 = !DILocation(line: 190, column: 10, scope: !230)
!242 = !DILocation(line: 190, column: 13, scope: !230)
!243 = !DILocation(line: 189, column: 32, scope: !230)
!244 = !DILocation(line: 191, column: 5, scope: !230)
!245 = !{i64 2148167076}
!246 = !DILocation(line: 192, column: 12, scope: !230)
!247 = !DILocation(line: 192, column: 5, scope: !230)
!248 = distinct !DISubprogram(name: "vatomic32_cmpxchg_acq", scope: !231, file: !231, line: 1110, type: !249, scopeLine: 1111, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!249 = !DISubroutineType(types: !250)
!250 = !{!14, !234, !14, !14}
!251 = !DILocalVariable(name: "a", arg: 1, scope: !248, file: !231, line: 1110, type: !234)
!252 = !DILocation(line: 1110, column: 36, scope: !248)
!253 = !DILocalVariable(name: "e", arg: 2, scope: !248, file: !231, line: 1110, type: !14)
!254 = !DILocation(line: 1110, column: 49, scope: !248)
!255 = !DILocalVariable(name: "v", arg: 3, scope: !248, file: !231, line: 1110, type: !14)
!256 = !DILocation(line: 1110, column: 62, scope: !248)
!257 = !DILocalVariable(name: "exp", scope: !248, file: !231, line: 1112, type: !14)
!258 = !DILocation(line: 1112, column: 15, scope: !248)
!259 = !DILocation(line: 1112, column: 32, scope: !248)
!260 = !DILocation(line: 1113, column: 5, scope: !248)
!261 = !{i64 2148172310}
!262 = !DILocation(line: 1114, column: 34, scope: !248)
!263 = !DILocation(line: 1114, column: 37, scope: !248)
!264 = !DILocation(line: 1114, column: 58, scope: !248)
!265 = !DILocation(line: 1114, column: 5, scope: !248)
!266 = !DILocation(line: 1117, column: 5, scope: !248)
!267 = !{i64 2148172364}
!268 = !DILocation(line: 1118, column: 12, scope: !248)
!269 = !DILocation(line: 1118, column: 5, scope: !248)
!270 = distinct !DISubprogram(name: "vatomic32_write_rel", scope: !231, file: !231, line: 446, type: !271, scopeLine: 447, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!271 = !DISubroutineType(types: !272)
!272 = !{null, !234, !14}
!273 = !DILocalVariable(name: "a", arg: 1, scope: !270, file: !231, line: 446, type: !234)
!274 = !DILocation(line: 446, column: 34, scope: !270)
!275 = !DILocalVariable(name: "v", arg: 2, scope: !270, file: !231, line: 446, type: !14)
!276 = !DILocation(line: 446, column: 47, scope: !270)
!277 = !DILocation(line: 448, column: 5, scope: !270)
!278 = !{i64 2148168542}
!279 = !DILocation(line: 449, column: 23, scope: !270)
!280 = !DILocation(line: 449, column: 26, scope: !270)
!281 = !DILocation(line: 449, column: 30, scope: !270)
!282 = !DILocation(line: 449, column: 5, scope: !270)
!283 = !DILocation(line: 450, column: 5, scope: !270)
!284 = !{i64 2148168588}
!285 = !DILocation(line: 451, column: 1, scope: !270)
!286 = distinct !DISubprogram(name: "vfutex_wake", scope: !82, file: !82, line: 34, type: !271, scopeLine: 35, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!287 = !DILocalVariable(name: "m", arg: 1, scope: !286, file: !82, line: 34, type: !234)
!288 = !DILocation(line: 34, column: 26, scope: !286)
!289 = !DILocalVariable(name: "v", arg: 2, scope: !286, file: !82, line: 34, type: !14)
!290 = !DILocation(line: 34, column: 39, scope: !286)
!291 = !DILocation(line: 36, column: 5, scope: !286)
!292 = !DILocation(line: 37, column: 1, scope: !286)
!293 = distinct !DISubprogram(name: "vfutex_wait", scope: !82, file: !82, line: 25, type: !271, scopeLine: 26, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!294 = !DILocalVariable(name: "m", arg: 1, scope: !293, file: !82, line: 25, type: !234)
!295 = !DILocation(line: 25, column: 26, scope: !293)
!296 = !DILocalVariable(name: "v", arg: 2, scope: !293, file: !82, line: 25, type: !14)
!297 = !DILocation(line: 25, column: 39, scope: !293)
!298 = !DILocalVariable(name: "s", scope: !293, file: !82, line: 27, type: !14)
!299 = !DILocation(line: 27, column: 15, scope: !293)
!300 = !DILocation(line: 27, column: 19, scope: !293)
!301 = !DILocation(line: 28, column: 28, scope: !302)
!302 = distinct !DILexicalBlock(scope: !293, file: !82, line: 28, column: 9)
!303 = !DILocation(line: 28, column: 9, scope: !302)
!304 = !DILocation(line: 28, column: 34, scope: !302)
!305 = !DILocation(line: 28, column: 31, scope: !302)
!306 = !DILocation(line: 28, column: 9, scope: !293)
!307 = !DILocation(line: 29, column: 9, scope: !302)
!308 = !DILocation(line: 30, column: 38, scope: !293)
!309 = !DILocation(line: 30, column: 5, scope: !293)
!310 = !DILocation(line: 31, column: 1, scope: !293)
!311 = distinct !DISubprogram(name: "vatomic32_inc_rel", scope: !312, file: !312, line: 2946, type: !313, scopeLine: 2947, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!312 = !DIFile(filename: "libvsync/include/vsync/atomic/internal/fallback.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "c23435a61c20c52067ad3a797590fbbd")
!313 = !DISubroutineType(types: !314)
!314 = !{null, !234}
!315 = !DILocalVariable(name: "a", arg: 1, scope: !311, file: !312, line: 2946, type: !234)
!316 = !DILocation(line: 2946, column: 32, scope: !311)
!317 = !DILocation(line: 2948, column: 33, scope: !311)
!318 = !DILocation(line: 2948, column: 11, scope: !311)
!319 = !DILocation(line: 2949, column: 1, scope: !311)
!320 = distinct !DISubprogram(name: "vatomic32_get_inc_rel", scope: !312, file: !312, line: 2506, type: !232, scopeLine: 2507, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!321 = !DILocalVariable(name: "a", arg: 1, scope: !320, file: !312, line: 2506, type: !234)
!322 = !DILocation(line: 2506, column: 36, scope: !320)
!323 = !DILocation(line: 2508, column: 34, scope: !320)
!324 = !DILocation(line: 2508, column: 12, scope: !320)
!325 = !DILocation(line: 2508, column: 5, scope: !320)
!326 = distinct !DISubprogram(name: "vatomic32_get_add_rel", scope: !231, file: !231, line: 2431, type: !327, scopeLine: 2432, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!327 = !DISubroutineType(types: !328)
!328 = !{!14, !234, !14}
!329 = !DILocalVariable(name: "a", arg: 1, scope: !326, file: !231, line: 2431, type: !234)
!330 = !DILocation(line: 2431, column: 36, scope: !326)
!331 = !DILocalVariable(name: "v", arg: 2, scope: !326, file: !231, line: 2431, type: !14)
!332 = !DILocation(line: 2431, column: 49, scope: !326)
!333 = !DILocation(line: 2433, column: 5, scope: !326)
!334 = !{i64 2148179570}
!335 = !DILocalVariable(name: "tmp", scope: !326, file: !231, line: 2434, type: !14)
!336 = !DILocation(line: 2434, column: 15, scope: !326)
!337 = !DILocation(line: 2435, column: 10, scope: !326)
!338 = !DILocation(line: 2435, column: 13, scope: !326)
!339 = !DILocation(line: 2435, column: 17, scope: !326)
!340 = !DILocation(line: 2434, column: 32, scope: !326)
!341 = !DILocation(line: 2436, column: 5, scope: !326)
!342 = !{i64 2148179616}
!343 = !DILocation(line: 2437, column: 12, scope: !326)
!344 = !DILocation(line: 2437, column: 5, scope: !326)
!345 = distinct !DISubprogram(name: "vatomic32_read_rlx", scope: !231, file: !231, line: 201, type: !232, scopeLine: 202, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!346 = !DILocalVariable(name: "a", arg: 1, scope: !345, file: !231, line: 201, type: !234)
!347 = !DILocation(line: 201, column: 33, scope: !345)
!348 = !DILocation(line: 203, column: 5, scope: !345)
!349 = !{i64 2148167114}
!350 = !DILocalVariable(name: "tmp", scope: !345, file: !231, line: 204, type: !14)
!351 = !DILocation(line: 204, column: 15, scope: !345)
!352 = !DILocation(line: 205, column: 10, scope: !345)
!353 = !DILocation(line: 205, column: 13, scope: !345)
!354 = !DILocation(line: 204, column: 32, scope: !345)
!355 = !DILocation(line: 206, column: 5, scope: !345)
!356 = !{i64 2148167160}
!357 = !DILocation(line: 207, column: 12, scope: !345)
!358 = !DILocation(line: 207, column: 5, scope: !345)
!359 = distinct !DISubprogram(name: "vatomic32_await_neq_rlx", scope: !312, file: !312, line: 4268, type: !327, scopeLine: 4269, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!360 = !DILocalVariable(name: "a", arg: 1, scope: !359, file: !312, line: 4268, type: !234)
!361 = !DILocation(line: 4268, column: 38, scope: !359)
!362 = !DILocalVariable(name: "c", arg: 2, scope: !359, file: !312, line: 4268, type: !14)
!363 = !DILocation(line: 4268, column: 51, scope: !359)
!364 = !DILocalVariable(name: "cur", scope: !359, file: !312, line: 4270, type: !14)
!365 = !DILocation(line: 4270, column: 15, scope: !359)
!366 = !DILocation(line: 4271, column: 5, scope: !367)
!367 = distinct !DILexicalBlock(scope: !359, file: !312, line: 4271, column: 5)
!368 = !DILocation(line: 4271, column: 5, scope: !369)
!369 = distinct !DILexicalBlock(scope: !367, file: !312, line: 4271, column: 5)
!370 = !DILocation(line: 4272, column: 9, scope: !371)
!371 = distinct !DILexicalBlock(scope: !369, file: !312, line: 4271, column: 59)
!372 = !DILocation(line: 4272, column: 9, scope: !373)
!373 = distinct !DILexicalBlock(scope: !371, file: !312, line: 4272, column: 9)
!374 = !DILocation(line: 4273, column: 5, scope: !371)
!375 = distinct !{!375, !366, !376, !198}
!376 = !DILocation(line: 4273, column: 5, scope: !367)
!377 = !DILocation(line: 4274, column: 12, scope: !359)
!378 = !DILocation(line: 4274, column: 5, scope: !359)
!379 = distinct !DISubprogram(name: "verification_loop_begin", scope: !380, file: !380, line: 28, type: !381, scopeLine: 29, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!380 = !DIFile(filename: "libvsync/include/vsync/common/verify.h", directory: "/opt", checksumkind: CSK_MD5, checksum: "692d84b0ec631f75349f61ab8937035c")
!381 = !DISubroutineType(types: !382)
!382 = !{null}
!383 = !DILocation(line: 31, column: 1, scope: !379)
!384 = distinct !DISubprogram(name: "verification_spin_start", scope: !380, file: !380, line: 33, type: !381, scopeLine: 34, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2)
!385 = !DILocation(line: 36, column: 1, scope: !384)
!386 = distinct !DISubprogram(name: "verification_spin_end", scope: !380, file: !380, line: 38, type: !387, scopeLine: 39, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!387 = !DISubroutineType(types: !388)
!388 = !{null, !205}
!389 = !DILocalVariable(name: "v", arg: 1, scope: !386, file: !380, line: 38, type: !205)
!390 = !DILocation(line: 38, column: 27, scope: !386)
!391 = !DILocation(line: 41, column: 1, scope: !386)
!392 = distinct !DISubprogram(name: "create_threads", scope: !21, file: !21, line: 88, type: !393, scopeLine: 90, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!393 = !DISubroutineType(types: !394)
!394 = !{null, !19, !5, !33, !30}
!395 = !DILocalVariable(name: "threads", arg: 1, scope: !392, file: !21, line: 88, type: !19)
!396 = !DILocation(line: 88, column: 28, scope: !392)
!397 = !DILocalVariable(name: "num_threads", arg: 2, scope: !392, file: !21, line: 88, type: !5)
!398 = !DILocation(line: 88, column: 45, scope: !392)
!399 = !DILocalVariable(name: "fun", arg: 3, scope: !392, file: !21, line: 88, type: !33)
!400 = !DILocation(line: 88, column: 71, scope: !392)
!401 = !DILocalVariable(name: "bind", arg: 4, scope: !392, file: !21, line: 89, type: !30)
!402 = !DILocation(line: 89, column: 24, scope: !392)
!403 = !DILocalVariable(name: "i", scope: !392, file: !21, line: 91, type: !5)
!404 = !DILocation(line: 91, column: 13, scope: !392)
!405 = !DILocation(line: 92, column: 12, scope: !406)
!406 = distinct !DILexicalBlock(scope: !392, file: !21, line: 92, column: 5)
!407 = !DILocation(line: 92, column: 10, scope: !406)
!408 = !DILocation(line: 92, column: 17, scope: !409)
!409 = distinct !DILexicalBlock(scope: !406, file: !21, line: 92, column: 5)
!410 = !DILocation(line: 92, column: 21, scope: !409)
!411 = !DILocation(line: 92, column: 19, scope: !409)
!412 = !DILocation(line: 92, column: 5, scope: !406)
!413 = !DILocation(line: 93, column: 40, scope: !414)
!414 = distinct !DILexicalBlock(scope: !409, file: !21, line: 92, column: 39)
!415 = !DILocation(line: 93, column: 9, scope: !414)
!416 = !DILocation(line: 93, column: 17, scope: !414)
!417 = !DILocation(line: 93, column: 20, scope: !414)
!418 = !DILocation(line: 93, column: 38, scope: !414)
!419 = !DILocation(line: 94, column: 40, scope: !414)
!420 = !DILocation(line: 94, column: 9, scope: !414)
!421 = !DILocation(line: 94, column: 17, scope: !414)
!422 = !DILocation(line: 94, column: 20, scope: !414)
!423 = !DILocation(line: 94, column: 38, scope: !414)
!424 = !DILocation(line: 95, column: 40, scope: !414)
!425 = !DILocation(line: 95, column: 9, scope: !414)
!426 = !DILocation(line: 95, column: 17, scope: !414)
!427 = !DILocation(line: 95, column: 20, scope: !414)
!428 = !DILocation(line: 95, column: 38, scope: !414)
!429 = !DILocation(line: 96, column: 25, scope: !414)
!430 = !DILocation(line: 96, column: 33, scope: !414)
!431 = !DILocation(line: 96, column: 36, scope: !414)
!432 = !DILocation(line: 96, column: 55, scope: !414)
!433 = !DILocation(line: 96, column: 63, scope: !414)
!434 = !DILocation(line: 96, column: 9, scope: !414)
!435 = !DILocation(line: 97, column: 5, scope: !414)
!436 = !DILocation(line: 92, column: 35, scope: !409)
!437 = !DILocation(line: 92, column: 5, scope: !409)
!438 = distinct !{!438, !412, !439, !198}
!439 = !DILocation(line: 97, column: 5, scope: !406)
!440 = !DILocation(line: 99, column: 1, scope: !392)
!441 = distinct !DISubprogram(name: "await_threads", scope: !21, file: !21, line: 102, type: !442, scopeLine: 103, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!442 = !DISubroutineType(types: !443)
!443 = !{null, !19, !5}
!444 = !DILocalVariable(name: "threads", arg: 1, scope: !441, file: !21, line: 102, type: !19)
!445 = !DILocation(line: 102, column: 27, scope: !441)
!446 = !DILocalVariable(name: "num_threads", arg: 2, scope: !441, file: !21, line: 102, type: !5)
!447 = !DILocation(line: 102, column: 44, scope: !441)
!448 = !DILocalVariable(name: "i", scope: !441, file: !21, line: 104, type: !5)
!449 = !DILocation(line: 104, column: 13, scope: !441)
!450 = !DILocation(line: 105, column: 12, scope: !451)
!451 = distinct !DILexicalBlock(scope: !441, file: !21, line: 105, column: 5)
!452 = !DILocation(line: 105, column: 10, scope: !451)
!453 = !DILocation(line: 105, column: 17, scope: !454)
!454 = distinct !DILexicalBlock(scope: !451, file: !21, line: 105, column: 5)
!455 = !DILocation(line: 105, column: 21, scope: !454)
!456 = !DILocation(line: 105, column: 19, scope: !454)
!457 = !DILocation(line: 105, column: 5, scope: !451)
!458 = !DILocation(line: 106, column: 22, scope: !459)
!459 = distinct !DILexicalBlock(scope: !454, file: !21, line: 105, column: 39)
!460 = !DILocation(line: 106, column: 30, scope: !459)
!461 = !DILocation(line: 106, column: 33, scope: !459)
!462 = !DILocation(line: 106, column: 9, scope: !459)
!463 = !DILocation(line: 107, column: 5, scope: !459)
!464 = !DILocation(line: 105, column: 35, scope: !454)
!465 = !DILocation(line: 105, column: 5, scope: !454)
!466 = distinct !{!466, !457, !467, !198}
!467 = !DILocation(line: 107, column: 5, scope: !451)
!468 = !DILocation(line: 108, column: 1, scope: !441)
!469 = distinct !DISubprogram(name: "common_run", scope: !21, file: !21, line: 48, type: !35, scopeLine: 49, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!470 = !DILocalVariable(name: "args", arg: 1, scope: !469, file: !21, line: 48, type: !13)
!471 = !DILocation(line: 48, column: 18, scope: !469)
!472 = !DILocalVariable(name: "run_info", scope: !469, file: !21, line: 50, type: !19)
!473 = !DILocation(line: 50, column: 17, scope: !469)
!474 = !DILocation(line: 50, column: 42, scope: !469)
!475 = !DILocation(line: 52, column: 9, scope: !476)
!476 = distinct !DILexicalBlock(scope: !469, file: !21, line: 52, column: 9)
!477 = !DILocation(line: 52, column: 19, scope: !476)
!478 = !DILocation(line: 52, column: 9, scope: !469)
!479 = !DILocation(line: 53, column: 26, scope: !476)
!480 = !DILocation(line: 53, column: 36, scope: !476)
!481 = !DILocation(line: 53, column: 9, scope: !476)
!482 = !DILocation(line: 57, column: 12, scope: !469)
!483 = !DILocation(line: 57, column: 22, scope: !469)
!484 = !DILocation(line: 57, column: 38, scope: !469)
!485 = !DILocation(line: 57, column: 48, scope: !469)
!486 = !DILocation(line: 57, column: 30, scope: !469)
!487 = !DILocation(line: 57, column: 5, scope: !469)
!488 = distinct !DISubprogram(name: "set_cpu_affinity", scope: !21, file: !21, line: 66, type: !489, scopeLine: 67, flags: DIFlagPrototyped, spFlags: DISPFlagLocalToUnit | DISPFlagDefinition, unit: !2, retainedNodes: !99)
!489 = !DISubroutineType(types: !490)
!490 = !{null, !5}
!491 = !DILocalVariable(name: "target_cpu", arg: 1, scope: !488, file: !21, line: 66, type: !5)
!492 = !DILocation(line: 66, column: 26, scope: !488)
!493 = !DILocation(line: 83, column: 5, scope: !488)
!494 = !DILocation(line: 83, column: 5, scope: !495)
!495 = distinct !DILexicalBlock(scope: !488, file: !21, line: 83, column: 5)
!496 = !DILocation(line: 83, column: 5, scope: !497)
!497 = distinct !DILexicalBlock(scope: !495, file: !21, line: 83, column: 5)
!498 = !DILocation(line: 83, column: 5, scope: !499)
!499 = distinct !DILexicalBlock(scope: !497, file: !21, line: 83, column: 5)
!500 = !DILocation(line: 85, column: 1, scope: !488)
