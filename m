Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797725753;
	b=kYUMeee+VLNztW5e8jIftyCGdvkNlM9W3m44IFV5M62+QUgOxneT+LM1Y3cG2HwDbT/G
	 2FvcgdqaYYFM6JPu//YVL5ZhZEXKXji3/ArDoLQHNseQ47cCkU5jhnpPAvTZpIWkISego
	 hAavxAE7rLqXT5JhwbVy7kc4FtWZHTHIpGMuSKwgwrE3F9AGRuyIprre/ZS1aYn53Ypdp
	 jSdqXt6v0DZtxMDTaImC/fL1yoOCUrOavdvlVpuId89p3RfAvRXhbdrfQkmHzkKZTvYH5
	 hfCgZRq7mzovbpcgZWBiPm1T+2vsMFr23/stBJgTcZUP0stYGeF4uM/fUk+ENHk04PA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797725753;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=88e2bTMcbEWjA5kLbW01VmIPT7RaXmyLkIFOu/ls95M=;
	b=I8Xd+txwM2qlHsxU4p8x9/xWfe8cNElbWIOpnjMfUdSz01ghBE2wpnf6ZDMCrCoi70OA
	 /jJV0zWRtJQl9xXP6tZnq3CYzRxkJ35yswfPvRPrm6/7Q7vhps4a+8XA9aSEVaZabLYKE
	 6twbkSjyPHCMDzrYt2KMQvM5eissPIsuRLEo/VN5tlPRdZobjxW0UtRBSGYZ/UWgydufq
	 HQ8lqiiY6mFdiMfw/mclBN0By8AiSXPPyrMjAgJtvZHG+hHTwebQar7uyGR5z69j/Zlsm
	 aY9yJiDfIduVAgoBH3yZof/dd7fRbGzYIjyTYFkcbaMa3gXptoZiu/ltIs3XjKGUCYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfI1AXGM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85935606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:15:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kfI1AXGM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6AD21F000DE
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797725753;
	bh=88e2bTMcbEWjA5kLbW01VmIPT7RaXmyLkIFOu/ls95M=;
	h=From:To:Subject:Date;
	b=kfI1AXGMcZUt9dPnXGhAirVg4bih6qVqRLoMDs2sLLR0UHL0dPZuT4R14wYZgKLn0
	 l4rEY+e6zQ8u5S9RxJGThM/eTGXHDBlYDyzDg5KHcVz7IGDt0Y177KXvIPpk/AHVna
	 qSAGSjCr+1692yQornz00vHkgP4Ylr/fx/kP894+NRmcuJ4jyyE9YA3ajQOsRv++NE
	 mvRU9w/rB7jJt2pm0O24x2+BZt+JCv2r5L0rlKrwuo/2CrFh7KvSsvnxg73leuEI82
	 0GinM42N79Us8UdEibsHytwT4iOYDj9dIGPjayDzjJBaZhuVmFrgG2GwBozuYK3nqT
	 eFswHrTk1A+IQ==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH v17 0/6] mptcp: add MSG_ZEROCOPY support
Date: Sun, 20 Dec 2026 08:15:22 +0800
Message-ID: <cover.1797725557.git.geliang@kernel.org>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This series adds MSG_ZEROCOPY support for MPTCP sockets, allowing
userspace to transmit data without intermediate kernel copies, and
provides corresponding selftests to exercise the new path.

v17:
 - drop the "widen data frag fields to u32" patch: the zerocopy dfrag
   size is now capped, the u16 fields suffice.
 - patch 3: rework the zerocopy dfrag layout. A new struct
   mptcp_zcopy_frag embeds mptcp_data_frag and holds a variable-length
   skb_frag_t vector. One dfrag covers a whole send burst across
   folios and iovec segments, so a burst needs one allocation and one
   ubuf reference instead of one per folio run.
 - patch 3: cap a zerocopy dfrag by MAX_SKB_FRAGS pages,
   MPTCP_SEND_BURST_SIZE bytes and the remaining send buffer, keeping
   at least one page for progress.
 - patch 3: partial acks walk the frag vector (mptcp_zcopy_trim) to
   release the acked page references and the send-buffer charge,
   instead of recomputing the charge from dfrag->offset.
 - patch 3: append the frag vector to the subflow skb in one pass
   (mptcp_zcopy_append); copied data keeps skb_can_coalesce().
 - patch 3: report the copy fallback with net_zcopy_complete()
   instead of clearing uarg->zerocopy by hand.
 - Remove the RECVERR fixes, ICMP error forwarding and the sockopt
   errqueue selftest (v16 patches 8-12) from this series.

v16:
 - merge the two cleanup patches into one.
 - drop the skbuff patch: the zerocopy flag race is avoided in MPTCP
   instead.
 - patch 4, address the AI review comments:
   - charge the pages a zerocopy dfrag spans to the msk send budget,
     so small writes can not pin far more pages than sk_sndbuf allows.
   - fall back to copy for folios larger than 4 GiB and for non
     user-backed iterators.
   - use skb_fill_page_desc_noacc() for zerocopy frags, no pfmemalloc
     sensing on user pages.
   - clear uarg->zerocopy only when the ubuf is not shared with an
     earlier send, avoiding the race with in-flight completions.
 - patch 5: annotate the setsockopt_seq write with WRITE_ONCE and the
   lockless read in subflow_syn_recv_sock() with READ_ONCE.
 - https://patchwork.kernel.org/project/mptcp/cover/cover.1796884991.git.tanggeliang@kylinos.cn/

v15:
 - patch 4 replaced: drop the skbuff factor-out, the coalesce helper
   is now private (mptcp_skb_can_coalesce, patch 6). The new patch 4
   avoids the RMW on uarg->zerocopy in msg_zerocopy_complete(), so a
   concurrent COPIED clear can not be lost.
 - patch 6, address the AI review comments:
   - charge all base pages spanned by a new zerocopy frag, so
     truesize never falls below the data length.
   - normalize page pinning errors to -EFAULT.
   - look up the tail ubuf from the rtx_queue, not first_pending,
     so reuse works after the dfrags are pushed.
   - clear uarg->zerocopy only when data was actually copied, so a
     failed send does not taint a reused ubuf.
 - patch 8: the probe saves errno before close() and uses KSFT_SKIP
   from kselftest.h.
 - new patches 10-11: fix RECVERR disable racing with the errqueue
   splice, and keep RECVERR setsockopt on the msk path during
   fallback.
 - new patch 14: check the RECVERR errqueue in mptcp_sockopt, with
   an nft rule rejecting SYNs with ICMP.
 - https://patchwork.kernel.org/project/mptcp/cover/cover.1796872674.git.tanggeliang@kylinos.cn/

v14:
 - new patch 5: widen data frag fields to u32. v13 patches 5-10
   become 6-11.
 - patch 6:
   - batch GUP, one dfrag per folio run, folio_put_refs().
   - drop the U16_MAX clamp and the large-page downgrade.
   - charge only overhead to protocol memory, reduce sk_wmem_queued
     on partial acks.
   - refuse skb reuse when pure state disagrees with NETIF_F_SG.
   - drop the send-side zerocopy clear, the stack reports COPIED.
   - reuse the tail dfrag's ubuf across sendmsg calls.
 - patch 8: probe exits 4 only for missing features, other errors
   fail. Run the sg off round for TCP too.
 - patch 9: drop kallsyms/caller-ns probes, check ip tool, cd to the
   script dir, run TCP before MPTCP, per-run TAP output.
 - patch 11: read RECVERR from the subflow. MP_JOIN errors are
   dropped, not kept.
 - https://patchwork.kernel.org/project/mptcp/cover/cover.1796808587.git.tanggeliang@kylinos.cn/

v13:
 - new patches 2, 9, 10.
 - patch 5, address the AI review comments:
   - check NETIF_F_SG in zc: non-SG subflows schedule memory and
     report SO_EE_CODE_ZEROCOPY_COPIED.
   - compare skb_zcopy(skb) with dfrag->ubuf in the reuse check.
   - use __skb_can_coalesce_netmem() (patch 4) to coalesce
     contiguous zerocopy slices.
   - pair sk_wmem_schedule() with sk_mem_charge(), uncharge in
     dfrag_clear().
   - simplify the fastopen check, drop the unused ubuf parameter.
   - commit message: add downgrade cases, U16_MAX clamp and
     accounting rules.
 - patches 7-8 update selftests.
 - https://patchwork.kernel.org/project/mptcp/cover/cover.1796798997.git.tanggeliang@kylinos.cn/

v12:
 - patch 3:
   Add 'truesize' variable to unify skb memory accounting - use PAGE_SIZE
   only for new zerocopy frags, otherwise use copy length.
   Moved tcp_wmem_schedule() inside 'if (!dfrag->ubuf)' block, eliminating
   the zerocopy fallback clearing path.
   Changed skb_zcopy_set() to unconditional call; PURE_ZEROCOPY flag and
   zc set only when NETIF_F_SG is supported.
   Added sk_wmem_schedule() check in mptcp_sendmsg_zerocopy_iter() to
   prevent memory limit bypass.
   Extended MSG_FASTOPEN condition with inet_test_bit(DEFER_CONNECT) to
   cover deferred connect path.
 - patch 6:
   Split MPTCP capability probe into separate IPv4 and IPv6 checks with
   individual SKIP messages.
 - patch 7:
   Simplified msg_zerocopy.sh wrapper by removing local capability check.
 - https://patchwork.kernel.org/project/mptcp/cover/cover.1796019473.git.tanggeliang@kylinos.cn/

v11:
- patch 3:
  Simplified tcp_wmem_schedule handling by calling it only for non-zerocopy
  dfrags, eliminating the NETIF_F_SG fallback path that cleared zerocopy
  via uarg_to_msgzc()->zerocopy = 0.
  Pass zc ? ubuf : NULL to mptcp_sendmsg_fastopen instead of always passing
  ubuf.
- patch 7:
  Added MPTCP zerocopy support check to msg_zerocopy.sh wrapper script
  before executing the net selftest.
  Added ../msg_zerocopy.sh to TEST_INCLUDES for out-of-tree builds.
  Added CONFIG_DUMMY=y to config file.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1795783388.git.tanggeliang@kylinos.cn/

v10:
- patch 3:
  Refactored tcp_wmem_schedule error handling to eliminate duplicate
  tcp_remove_empty_skb() calls by consolidating the error path.
  Added NETIF_F_SG capability check to disable zerocopy when scatter-gather
  is not supported.
  Added PAGE_SIZE > U16_MAX + 1 check to disable zerocopy on large-page
  architectures.
  Changed memory accounting to use a local zc flag instead of calling
  skb_zcopy_pure() directly.
  Removed sk_wmem_schedule check for zerocopy dfrag allocation path.
- patch 5:
  Added MPTCP mentions in additional documentation sections (error format
  and loopback implementation).
- patch 6:
  Added check_mptcp_support() helper to probe MPTCP and zerocopy support
  before running tests.
  Added "check" test option for capability detection.
  Improved shell script to conditionally run MPTCP tests based on support
  detection.
  Reordered protocol list in usage message.
- patch 7:
  Changed msg_zerocopy.sh from a symlink to a proper script that sources
  mptcp_lib.sh and calls mptcp_lib_check_mptcp before executing the net
  selftest.
  Added CONFIG_DUMMY=y to config file.
  Changed Makefile to use $(LINK.c) instead of $(CC) for proper linking.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1795753727.git.tanggeliang@kylinos.cn/

v9:
- drop "ipv4: fix uninitialized memory in zerocopy cmsg".
- patch 3:
  The dfrag memory accounting now uses PAGE_SIZE for zerocopy dfrags
  instead of the actual data length, and sk_wmem_schedule checks are
  skipped for zerocopy paths.
  A page reference leak was fixed when iov_iter_get_pages2 returns zero.
  mptcp_sendmsg_fastopen helper now accepts and forwards the ubuf
  parameter.
  Error handling has been improved by using uarg_to_msgzc()->zerocopy = 0
  instead of net_zcopy_put_abort, and the success path now checks ubuf
  directly rather than the zc flag.
  Additionally, MSG_FASTOPEN flag clearing is handled separately from the
  SOCK_ZEROCOPY check.
- patch 4:
  mptcp_setsockopt_sol_socket_zerocopy helper now increments the setsockopt
  sequence counter and iterates through all subflows, setting SOCK_ZEROCOPY
  on each one and updating their setsockopt_seq values.
  Additionally, sync_socket_options has been updated to synchronize the
  SOCK_ZEROCOPY flag to keep subflows consistent with the msk.
- patch 5:
  Documentation has been updated to reflect MPTCP support in the
  msg_zerocopy guide.
- patch 6:
  add mptcp support for selftests msg_zerocopy.c.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1795591278.git.tanggeliang@kylinos.cn/

v8:
- Add pg_off + pg_len overflow check in mptcp_sendmsg_zerocopy_iter() to
  cap the sum at U16_MAX, preventing silent wraparound in dfrag->offset
  during partial ACK processing.
- Reorder kzalloc_obj() before sk_wmem_schedule() to eliminate erroneous
  sk_forward_alloc_add() on allocation failure path.
- Update caller to handle -EAGAIN/-ENOMEM by jumping to wait_for_memory,
  preserving blocking socket semantics.
- Refactor wait_for_completions_zc() to use clock_gettime(CLOCK_MONOTONIC)
  instead of loop counter, preventing premature exit when poll() returns
  immediately after shut_wr().
- Add retry loop in do_sendmsg_zc() to handle short writes from
  sendmsg(MSG_ZEROCOPY).
- Skip wait_for_completions_zc() when size is 0 to avoid 5-second stall on
  MPTFO transfers.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1795421388.git.tanggeliang@kylinos.cn/

v7:
- Add the pg_len / pg_off defensive truncation directly inside
  mptcp_sendmsg_zerocopy_iter() (the new helper in patch 5). When
  iov_iter_get_pages2() returns more than U16_MAX bytes, the excess
  is reverted from the iov_iter so the next iteration picks it up
  cleanly. When the page offset exceeds U16_MAX (on 256KB-page
  kernels like PowerPC and Hexagon), the call returns -EFAULT
  instead of silently truncating. The non-zerocopy path is left
  untouched.
- Refactor mptcp_sendmsg_zerocopy_iter() to return the per-iteration
  byte count as ssize_t so the caller can simply accumulate via
  copied += ret; this drops a ssize_t *copied out-parameter.
- Clean up and fix the zerocopy completion path in mptcp_connect.c
- https://patchwork.kernel.org/project/mptcp/cover/cover.1784260668.git.tanggeliang@kylinos.cn/

v6:
- Add patch 2 to widen offset field in struct mptcp_data_frag from u16 to
  u32 to support page sizes up to 4GB on architectures with large page
  sizes (256KB on PowerPC and Hexagon). This prevents offset wrap-around
  when page fragment offset exceeds 65535.
- Add patch 5 to fix uninitialized memory leak in IPv4 error queue
  handling for zerocopy completion notifications. Add early check for
  SO_EE_ORIGIN_ZEROCOPY in ipv4_datagram_support_cmsg() to prevent
  reading uninitialized memory from ip_hdr(skb)->saddr.
- Refactor zerocopy completion notification draining logic in selftests.
  Extract process_zc_cmsg() helper to process individual control messages.
  Extract drain_errqueue() helper to handle error queue draining.
  Simplify wait_for_zc_completions() main loop from 6 levels to 3 levels.
  Move variables to their actual usage scope for better maintainability.
- Use batched polling (200ms intervals with 5s total timeout) to drain
  completion notifications for large transfers that may generate multiple
  completion events.
- Parse error queue messages to verify all sent data has been ACKed before
  breaking the completion loop.
- Reset msg_controllen each iteration of the inner reap loop to prevent
  truncation of control messages.
- Use >= instead of > in the MPTFO size adjustment so file_size reaches 0
  when the whole file is sent via fast open.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1784188064.git.tanggeliang@kylinos.cn/

v5:
- A new patch to align struct mptcp_data_frag to 8 bytes on 32-bit.
- Prevent coalescing of dfrags with different ubuf instances into the same
  subflow skb to avoid premature completion notifications.
- Return -EFAULT instead of -EAGAIN when iov_iter_get_pages2() returns 0
  to properly signal iterator exhaustion.
- Account for dfrag metadata overhead in sk_wmem_queued_add() to prevent
  bypassing socket memory limits.
- Widen data_len field from u16 to u32 to prevent truncation on 64KB-page
  kernels (ARM64, PPC64).
- In selftests, use batched polling (200ms intervals with 5s total timeout)
  to drain completion notifications for large transfers that may generate
  multiple completion events.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1784113088.git.tanggeliang@kylinos.cn/

v4:
- two more cleanups, patch 2 and patch 7.
- net/mptcp/protocol.c, mptcp_sendmsg_frag(): pull the type-mismatch
  check out of the if (can_coalesce) block and use the standard
  skb_zcopy_pure() helper; mptcp_sendmsg_zerocopy_iter() now
  calls iov_iter_revert() before put_page() in the kzalloc failure
  path so a retry starts from the same iterator offset.
- tools/testing/selftests/net/mptcp/mptcp_connect.c, copyfd_io_zc():
  reset msg_controllen each iteration of the inner reap loop using a
  do {} while block; use >= instead of > in the MPTFO size
  adjustment so file_size reaches 0 when the whole file is sent via
  fast open.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1783992745.git.tanggeliang@kylinos.cn/

v3:
- Force fresh skb when mixing zerocopy and kernel-copy fragments.
- Simplify zero-copy availability check by using SOCK_ZEROCOPY flag
  directly.
- Validate SO_ZEROCOPY value in setsockopt and avoid affecting
  fallback subflow.
- In selftests, drain MPTFO partial data, use poll+recvmsg for completion
  notifications with timeout, and verify getsockopt round-trip.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1783913332.git.tanggeliang@kylinos.cn/

v2:
- patch 2, never mix PURE_ZEROCOPY frags with kernel-copy frags in the
  same skb; handle fallback, return values.
- patch 3, a new patch to handle SO_ZEROCOPY in setsockopt.
- patch 4, set SO_ZEROCOPY, handle listen_mode, error queue.
- https://patchwork.kernel.org/project/mptcp/cover/cover.1783821830.git.tanggeliang@kylinos.cn/

v1:
- https://patchwork.kernel.org/project/mptcp/cover/cover.1783774784.git.tanggeliang@kylinos.cn/

Geliang Tang (6):
  mptcp: use local variables tp and subflow in sendmsg_frag
  mptcp: remove redundant orig_offset in carve_data_frag
  mptcp: add MSG_ZEROCOPY support
  mptcp: handle SO_ZEROCOPY in setsockopt
  selftests: net: msg_zerocopy: add MPTCP support
  selftests: mptcp: cover msg_zerocopy test

 Documentation/networking/msg_zerocopy.rst     |   8 +-
 net/mptcp/protocol.c                          | 353 ++++++++++++++++--
 net/mptcp/protocol.h                          |   1 +
 net/mptcp/sockopt.c                           |  30 +-
 net/mptcp/subflow.c                           |   2 +-
 tools/testing/selftests/net/mptcp/.gitignore  |   1 +
 tools/testing/selftests/net/mptcp/Makefile    |   7 +-
 tools/testing/selftests/net/mptcp/config      |   1 +
 .../selftests/net/mptcp/msg_zerocopy.sh       |  35 ++
 tools/testing/selftests/net/msg_zerocopy.c    |  37 ++
 tools/testing/selftests/net/msg_zerocopy.sh   |  48 ++-
 11 files changed, 481 insertions(+), 42 deletions(-)
 create mode 100755 tools/testing/selftests/net/mptcp/msg_zerocopy.sh

-- 
2.55.0

