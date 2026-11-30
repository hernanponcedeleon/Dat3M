; ModuleID = 'benchmarks/miscellaneous/symmetry_cf_serial_f.c'
source_filename = "benchmarks/miscellaneous/symmetry_cf_serial_f.c"
target datalayout = "e-m:o-p270:32:32-p271:32:32-p272:64:64-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "arm64-apple-macosx26.0.0"

@x = global i32 0, align 4, !dbg !0
@__func__.worker = private unnamed_addr constant [7 x i8] c"worker\00", align 1, !dbg !7
@.str = private unnamed_addr constant [23 x i8] c"symmetry_cf_serial_f.c\00", align 1, !dbg !14
@.str.1 = private unnamed_addr constant [7 x i8] c"x == 0\00", align 1, !dbg !19

; Function Attrs: noinline nounwind ssp uwtable(sync)
define ptr @worker(ptr noundef %0) #0 !dbg !33 {
  %2 = alloca ptr, align 8
  store ptr %0, ptr %2, align 8
    #dbg_declare(ptr %2, !37, !DIExpression(), !38)
  %3 = call i32 @__VERIFIER_nondet_int(), !dbg !39
  %4 = icmp ne i32 %3, 0, !dbg !39
  br i1 %4, label %5, label %6, !dbg !39

5:                                                ; preds = %1
  store atomic i32 1, ptr @x seq_cst, align 4, !dbg !41
  br label %17, !dbg !43

6:                                                ; preds = %1
  %7 = load atomic i32, ptr @x seq_cst, align 4, !dbg !44
  %8 = icmp eq i32 %7, 0, !dbg !46
  %9 = xor i1 %8, true, !dbg !47
  %10 = zext i1 %9 to i32, !dbg !47
  %11 = sext i32 %10 to i64, !dbg !47
  %12 = icmp ne i64 %11, 0, !dbg !47
  br i1 %12, label %13, label %15, !dbg !47

13:                                               ; preds = %6
  call void @__assert_rtn(ptr noundef @__func__.worker, ptr noundef @.str, i32 noundef 22, ptr noundef @.str.1) #3, !dbg !47
  unreachable, !dbg !47

14:                                               ; No predecessors!
  br label %16, !dbg !47

15:                                               ; preds = %6
  br label %16, !dbg !47

16:                                               ; preds = %15, %14
  br label %17

17:                                               ; preds = %16, %5
  ret ptr null, !dbg !48
}

declare i32 @__VERIFIER_nondet_int() #1

; Function Attrs: cold noreturn
declare void @__assert_rtn(ptr noundef, ptr noundef, i32 noundef, ptr noundef) #2

; Function Attrs: noinline nounwind ssp uwtable(sync)
define i32 @main() #0 !dbg !49 {
  %1 = alloca i32, align 4
  %2 = alloca ptr, align 8
  %3 = alloca ptr, align 8
  store i32 0, ptr %1, align 4
    #dbg_declare(ptr %2, !52, !DIExpression(), !76)
    #dbg_declare(ptr %3, !77, !DIExpression(), !78)
  %4 = call i32 @pthread_create(ptr noundef %2, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !79
  %5 = load ptr, ptr %2, align 8, !dbg !80
  %6 = call i32 @"\01_pthread_join"(ptr noundef %5, ptr noundef null), !dbg !81
  %7 = call i32 @pthread_create(ptr noundef %3, ptr noundef null, ptr noundef @worker, ptr noundef null), !dbg !82
  %8 = load ptr, ptr %3, align 8, !dbg !83
  %9 = call i32 @"\01_pthread_join"(ptr noundef %8, ptr noundef null), !dbg !84
  ret i32 0, !dbg !85
}

declare i32 @pthread_create(ptr noundef, ptr noundef, ptr noundef, ptr noundef) #1

declare i32 @"\01_pthread_join"(ptr noundef, ptr noundef) #1

attributes #0 = { noinline nounwind ssp uwtable(sync) "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #1 = { "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #2 = { cold noreturn "disable-tail-calls"="true" "frame-pointer"="non-leaf-no-reserve" "no-trapping-math"="true" "stack-protector-buffer-size"="8" "target-cpu"="apple-m1" "target-features"="+aes,+altnzcv,+ccdp,+ccidx,+ccpp,+complxnum,+crc,+dit,+dotprod,+flagm,+fp-armv8,+fp16fml,+fptoint,+fullfp16,+jsconv,+lse,+neon,+pauth,+perfmon,+predres,+ras,+rcpc,+rdm,+sb,+sha2,+sha3,+specrestrict,+ssbs,+v8.1a,+v8.2a,+v8.3a,+v8.4a,+v8a" "tune-cpu"="apple-m5" }
attributes #3 = { cold noreturn }

!llvm.module.flags = !{!26, !27, !28, !29, !30, !31}
!llvm.dbg.cu = !{!2}
!llvm.ident = !{!32}

!0 = !DIGlobalVariableExpression(var: !1, expr: !DIExpression())
!1 = distinct !DIGlobalVariable(name: "x", scope: !2, file: !3, line: 15, type: !22, isLocal: false, isDefinition: true)
!2 = distinct !DICompileUnit(language: DW_LANG_C11, file: !3, producer: "Homebrew clang version 23.1.0", isOptimized: false, runtimeVersion: 0, emissionKind: FullDebug, retainedTypes: !4, globals: !6, splitDebugInlining: false, nameTableKind: Apple, sysroot: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk", sdk: "MacOSX26.sdk")
!3 = !DIFile(filename: "benchmarks/miscellaneous/symmetry_cf_serial_f.c", directory: "/Users/hponcedeleon/git/Dat3M", checksumkind: CSK_MD5, checksum: "3d19423ab9af35adc35044e9c1cefb00")
!4 = !{!5}
!5 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: null, size: 64)
!6 = !{!7, !14, !19, !0}
!7 = !DIGlobalVariableExpression(var: !8, expr: !DIExpression())
!8 = distinct !DIGlobalVariable(scope: null, file: !3, line: 22, type: !9, isLocal: true, isDefinition: true)
!9 = !DICompositeType(tag: DW_TAG_array_type, baseType: !10, size: 56, elements: !12)
!10 = !DIDerivedType(tag: DW_TAG_const_type, baseType: !11)
!11 = !DIBasicType(name: "char", size: 8, encoding: DW_ATE_signed_char)
!12 = !{!13}
!13 = !DISubrange(count: 7)
!14 = !DIGlobalVariableExpression(var: !15, expr: !DIExpression())
!15 = distinct !DIGlobalVariable(scope: null, file: !3, line: 22, type: !16, isLocal: true, isDefinition: true)
!16 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 184, elements: !17)
!17 = !{!18}
!18 = !DISubrange(count: 23)
!19 = !DIGlobalVariableExpression(var: !20, expr: !DIExpression())
!20 = distinct !DIGlobalVariable(scope: null, file: !3, line: 22, type: !21, isLocal: true, isDefinition: true)
!21 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 56, elements: !12)
!22 = !DIDerivedType(tag: DW_TAG_typedef, name: "atomic_int", file: !23, line: 104, baseType: !24)
!23 = !DIFile(filename: "/opt/homebrew/Cellar/llvm/23.1.0/lib/clang/23/include/stdatomic.h", directory: "", checksumkind: CSK_MD5, checksum: "f17199a988fe91afffaf0f943ef87096")
!24 = !DIDerivedType(tag: DW_TAG_atomic_type, baseType: !25)
!25 = !DIBasicType(name: "int", size: 32, encoding: DW_ATE_signed)
!26 = !{i32 2, !"SDK Version", [2 x i32] [i32 26, i32 5]}
!27 = !{i32 7, !"Dwarf Version", i32 5}
!28 = !{i32 2, !"Debug Info Version", i32 3}
!29 = !{i32 8, !"PIC Level", i32 2}
!30 = !{i32 7, !"uwtable", i32 1}
!31 = !{i32 7, !"frame-pointer", i32 4}
!32 = !{!"Homebrew clang version 23.1.0"}
!33 = distinct !DISubprogram(name: "worker", scope: !3, file: !3, line: 17, type: !34, scopeLine: 18, flags: DIFlagPrototyped, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !36)
!34 = !DISubroutineType(types: !35)
!35 = !{!5, !5}
!36 = !{}
!37 = !DILocalVariable(name: "arg", arg: 1, scope: !33, file: !3, line: 17, type: !5)
!38 = !DILocation(line: 17, column: 20, scope: !33)
!39 = !DILocation(line: 19, column: 9, scope: !40)
!40 = distinct !DILexicalBlock(scope: !33, file: !3, line: 19, column: 9)
!41 = !DILocation(line: 20, column: 11, scope: !42)
!42 = distinct !DILexicalBlock(scope: !40, file: !3, line: 19, column: 34)
!43 = !DILocation(line: 21, column: 5, scope: !42)
!44 = !DILocation(line: 22, column: 16, scope: !45)
!45 = distinct !DILexicalBlock(scope: !40, file: !3, line: 21, column: 12)
!46 = !DILocation(line: 22, column: 18, scope: !45)
!47 = !DILocation(line: 22, column: 9, scope: !45)
!48 = !DILocation(line: 24, column: 5, scope: !33)
!49 = distinct !DISubprogram(name: "main", scope: !3, file: !3, line: 27, type: !50, scopeLine: 28, spFlags: DISPFlagDefinition, unit: !2, retainedNodes: !36)
!50 = !DISubroutineType(types: !51)
!51 = !{!25}
!52 = !DILocalVariable(name: "t1", scope: !49, file: !3, line: 29, type: !53)
!53 = !DIDerivedType(tag: DW_TAG_typedef, name: "pthread_t", file: !54, line: 31, baseType: !55)
!54 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_t.h", directory: "", checksumkind: CSK_MD5, checksum: "086fc6d7dc3c67fdb87e7376555dcfd7")
!55 = !DIDerivedType(tag: DW_TAG_typedef, name: "__darwin_pthread_t", file: !56, line: 118, baseType: !57)
!56 = !DIFile(filename: "/Library/Developer/CommandLineTools/SDKs/MacOSX26.sdk/usr/include/sys/_pthread/_pthread_types.h", directory: "", checksumkind: CSK_MD5, checksum: "4e2ea0e1af95894da0a6030a21a8ebee")
!57 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !58, size: 64)
!58 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "_opaque_pthread_t", file: !56, line: 103, size: 65536, elements: !59)
!59 = !{!60, !62, !72}
!60 = !DIDerivedType(tag: DW_TAG_member, name: "__sig", scope: !58, file: !56, line: 104, baseType: !61, size: 64)
!61 = !DIBasicType(name: "long", size: 64, encoding: DW_ATE_signed)
!62 = !DIDerivedType(tag: DW_TAG_member, name: "__cleanup_stack", scope: !58, file: !56, line: 105, baseType: !63, size: 64, offset: 64)
!63 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !64, size: 64)
!64 = distinct !DICompositeType(tag: DW_TAG_structure_type, name: "__darwin_pthread_handler_rec", file: !56, line: 57, size: 192, elements: !65)
!65 = !{!66, !70, !71}
!66 = !DIDerivedType(tag: DW_TAG_member, name: "__routine", scope: !64, file: !56, line: 58, baseType: !67, size: 64)
!67 = !DIDerivedType(tag: DW_TAG_pointer_type, baseType: !68, size: 64)
!68 = !DISubroutineType(types: !69)
!69 = !{null, !5}
!70 = !DIDerivedType(tag: DW_TAG_member, name: "__arg", scope: !64, file: !56, line: 59, baseType: !5, size: 64, offset: 64)
!71 = !DIDerivedType(tag: DW_TAG_member, name: "__next", scope: !64, file: !56, line: 60, baseType: !63, size: 64, offset: 128)
!72 = !DIDerivedType(tag: DW_TAG_member, name: "__opaque", scope: !58, file: !56, line: 106, baseType: !73, size: 65408, offset: 128)
!73 = !DICompositeType(tag: DW_TAG_array_type, baseType: !11, size: 65408, elements: !74)
!74 = !{!75}
!75 = !DISubrange(count: 8176)
!76 = !DILocation(line: 29, column: 15, scope: !49)
!77 = !DILocalVariable(name: "t2", scope: !49, file: !3, line: 29, type: !53)
!78 = !DILocation(line: 29, column: 19, scope: !49)
!79 = !DILocation(line: 30, column: 5, scope: !49)
!80 = !DILocation(line: 31, column: 18, scope: !49)
!81 = !DILocation(line: 31, column: 5, scope: !49)
!82 = !DILocation(line: 32, column: 5, scope: !49)
!83 = !DILocation(line: 33, column: 18, scope: !49)
!84 = !DILocation(line: 33, column: 5, scope: !49)
!85 = !DILocation(line: 34, column: 5, scope: !49)
