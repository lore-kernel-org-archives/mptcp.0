Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797871338;
	b=sQUsFEztNyiZtdtt4aHIkUsZNFLzajsdHDBFZrwVPzwxAlfE7dijH7THec+Y513w28BV
	 NoTKphBBjfYaGJOd4XvzUIBu8mz9cBnj0Liis3rNjNWg+SnRPgx2muUuJWaQI/fi7K/ea
	 iL2Hv2aSvRrsL3+FFbsdfZ1XAAHoWgmsnohr7bV2iG1wBTbTh2rm/jX/uhXUVgsHs6jGB
	 0FPD+CXgcNiU4zfH4+gtu7PG3EpE8FaFUSBCl75IMbwSgGvmpX16aZFjaX8rdcfZIwBlN
	 LYV342w0oxYrhrwEJvqtYzWyN0J4mPiU2cHXVWp+N1BHOaz0knKhiTxmBmY07WggJeQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871338;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yo/rNz75BKXmZ62MA9V4G48+1dfj342TxLpNg0tnLzo=;
	b=oJQfYo0UShtWj8I4XGRuZtPSAyjBIHBneawdipOX0mqWX1syKF1jrjavVrVIAERlIE0G
	 1RNwcRG+MiK5OVCecKYZQto35euvQLNUpEflyxZ8K6Wx2RS9MebxoPPjy8pu8fNddrgvG
	 hVff0JAYJDXm2esxv6mLyuusSTQ/qRCehgJ1fDCoN1UYD9kbcF9KEkYCf1PQod10SPuJX
	 z8CTQGWSe9VtaqK1IY4xTDQt7fVL4uU6C9zZjIB2I6IFKzIz5iLQw1jP1xF57xxygONT+
	 tZjz0jEKGgROSPiRcF73WFZMRaYDIWkECIPtn1By2LfhD/1DIubHqWhcUTpCt6qcuVQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cE+RRpg7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4610B606A330
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 16:42:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cE+RRpg7
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797871337;
	b=rihaK7t7XQGOqmrY835mW6+ki0ecfeQATIhzZMpQ4A03IVC0x8rkb/ChNRU11Rj2KJJ5
	 o1lm0UghcwvUmlth2z1pjsQQUnGbUQsGia1aEVqUg6bN1oCaX70JhVxTSgGiYDf8sdYb6
	 PKNQRTS+nX/RxcyUsJIDIB8LVMc3QZkPwBIhfm7soHvUE4wuTxH06DCUSTKgDM9gf2y5r
	 xc6PKdmX6yS1tRB25u61C+ufEUHF0zpYOZjMCcMC0jilQlbFQTjb4M/f01vP6X/pXFaqi
	 Izh1K8Xfrnla0G8IhdtOaOqZ4moyT38z9KK7n/kevUrms8W3X+UqF5T75CHvf9bW9sg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797871337;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yo/rNz75BKXmZ62MA9V4G48+1dfj342TxLpNg0tnLzo=;
	b=ZDlXGbbLtcwcDbzXxKS10xiHUmv9/MBHVTxaC+SvJH2xAIdtBpF3EL4kRySchl4ihV18
	 MdauqSDjvevEyS3QhyXQ6zAfQz43dMvuhGLL2Rck/evMzhw/2d3FUtVUrbV6j0dq/In3j
	 0Yhqflg+kqQGecxyEHmeRJTniZaFHUYUFMvJoYm3fyui2pl60UN7aLZ9dmpuVVOlPqgu3
	 NOupSXCnR/WUXRSXyAvOLeDjRXM4maii2u19ANjUvFPESD//2T03U/luoItq9F0DeMl3F
	 aJHV4Z2cSikZZqm5KV2bzSoOuQARan+tHtgfnHQRqsqD4jipx1CrQ7OpAo0APgoZm5w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 589C81F000DA
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 16:42:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797871337;
	bh=Yo/rNz75BKXmZ62MA9V4G48+1dfj342TxLpNg0tnLzo=;
	h=From:Date:Subject:To:Reply-To;
	b=cE+RRpg7JIG9yTobuUqkM/VE5mhPPhE3CJZJda8cHKZg7+ss3a+CMh87+bSF7GsZW
	 taCm4RHRsP0zB0HsPZhle2SugO9kxEoNLzF9nH5jLDXrwe7uZ9eyq/3sxc5fDynmy/
	 upc/qMoDSTbeoBUupWr8cn4d5+3PzGsjXSvSw6jInjbvoZ7MRhAqEG8HDgj7MK7qhb
	 oO5EFJVHlcR8Z/nqVUOOvDXV08gNWGSnyLFTxiIVyc/4OtsE2Z1NlvwkuZJqCjjA6B
	 WXqHQknbULSJqqC3u+DAX0+uUvIblWHLUmIjB6I4KiWPZleuoNwX/eEjSJA2zIR50S
	 ilHclztqex4cw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E3CA156343
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 16:42:16 +0000 (UTC)
From: Sergio via B4 Relay <devnull+alb.metnir.com@kernel.org>
Date: Mon, 21 Dec 2026 17:42:16 +0100
Subject: [PATCH mptcp-net] mptcp: pm: fix ADD_ADDR timer marked done while
 re-armed
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261221-mptcp-pm-add-addr-timer-done-v1-1-bdf5072c3267@metnir.com>
X-B4-Tracking: v=1; b=H4sIAOdWKWsC/yWMzQrCMBAGX6Xs2YUmUIu+injIz6fdQ9KwCVIof
 fdGPcxhDjM7Vaig0n3YSfGRKmvuYi4DhcXlN1hid7KjvRprDafSQuGS2MX4RblJgnJcM9jdvDd
 +DH6eQH1RFC/ZfvsH/cuMRs/jOAGCpBEaeQAAAA==
X-Change-ID: 20261221-mptcp-pm-add-addr-timer-done-a9bb1b0cb75e
To: MPTCP Linux <mptcp@lists.linux.dev>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797871336; l=4232;
 i=alb@metnir.com; s=20261221; h=from:subject:message-id;
 bh=4hGBpM4fh6puCA6XiTWFc95wVe2tABZErwzCzv78X/8=;
 b=z6G5UMCLduWLa3zHlsfevkPjrmZGVSCNuhmjjY+WrO6RHPbowVSjZF9N7biaUu43NMgahdA7b
 Sb9QFsXZ8SrChJHJ4mmKWCscNMXSwHJkfHVmYuePooKrOy8Rt3wlu4f
X-Developer-Key: i=alb@metnir.com; a=ed25519;
 pk=dXizx3Wsse1mcDLbGQg73Tc0SyLFq2vvVdxXfCLxtKg=
X-Endpoint-Received: by B4 Relay for alb@metnir.com/20261221 with
 auth_id=1948
X-Original-From: Sergio <alb@metnir.com>
Reply-To: alb@metnir.com
Content-Transfer-Encoding: 7bit

From: Sergio <alb@metnir.com>

The ADD_ADDR retransmission timer handler sets entry->timer_done when
it does not reschedule the timer, so that
mptcp_pm_free_announced_list() can skip sk_stop_timer_sync() for it.

With the userspace PM, mptcp_pm_announced_alloc() can re-arm the timer
of an address that is already announced: under pm.lock, it clears
timer_done and calls sk_reset_timer(). The handler sets timer_done
without pm.lock, so nothing orders its store against that re-arm. The
re-arm can run after the timer was dequeued and before the handler
takes the socket lock, or, for a msk in TCP_CLOSE, while the handler
runs, since that path does not look at sock_owned_by_user(). In both
cases the timer ends up queued with timer_done set, and
mptcp_pm_free_announced_list() frees the entry without stopping it:

  BUG: KASAN: slab-use-after-free in __run_timers+0x820/0x880
  Write of size 8 at addr ffff888003fd9738 by task poc/103

  Allocated by task 105:
   mptcp_pm_announced_alloc
   mptcp_pm_nl_announce_doit
   genl_family_rcv_msg_doit

  Last potentially related work creation:
   kvfree_call_rcu
   mptcp_pm_destroy
   mptcp_destroy
   __mptcp_destroy_sock
   __mptcp_close

  The buggy address is located 56 bytes inside of
   freed 128-byte region [ffff888003fd9700, ffff888003fd9780)

Set timer_done under pm.lock, and only when the timer is not pending.
The handler and the re-arm are then serialised: either the handler
marks the timer as done before the re-arm clears the flag, or it finds
the timer pending and leaves the flag alone. Checking
sock_owned_by_user() before the TCP_CLOSE test would not be enough,
because the re-arm can complete before the handler takes the socket
lock.

This issue was found with an LLM-based code research harness. The
reproducer and this fix were written with its assistance, and the fix
was tested with the reproducer on a KASAN kernel.

Fixes: b7b9a4615697 ("mptcp: pm: ADD_ADDR rtx: free sk if last")
Cc: stable@vger.kernel.org
Signed-off-by: Sergio <alb@metnir.com>
---
Tested on 64d0b2eb8742, x86_64, under QEMU TCG. With KASAN, the
reproducer no longer triggers the report (2731 attempts in 200 s; it
did within 300 before). With PROVE_LOCKING, DEBUG_ATOMIC_SLEEP,
DEBUG_OBJECTS_TIMERS and DEBUG_OBJECTS_FREE, and a test-only mdelay()
before bh_lock_sock() in the handler to place the re-arm there: without
the fix debugobjects reports "free active object ... timer_list" for
the entry in each round, with it nothing is reported and
userspace_pm.sh passes. mptcp_join.sh was not run.

Two things I was not sure about:

- mptcp_pm_free_announced_list() still reads timer_done without
  pm.lock. I think it is safe once the entry is off anno_list, but KCSAN
  may report it. I left it alone to keep the fix small: tell me if you
  want READ_ONCE()/WRITE_ONCE() in this patch.

- I could not find how the handler's final sock_put() can end up in
  mptcp_pm_free_announced_list() on mainline: I only see it called from
  mptcp_destroy() and mptcp_disconnect(). If it cannot, would you rather
  drop timer_done and always stop the timer synchronously there?

I have not prepared backports for the stable trees.
---
 net/mptcp/pm.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 1d114e3b3284dddadc00e51dd47f074f713a9089..860ac277a15211a725b5850e1b72cb6d38d28564 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -425,11 +425,16 @@ static void mptcp_pm_add_addr_timer(struct timer_list *timer)
 		mptcp_pm_subflow_established(msk);
 
 out:
-	if (timeout)
+	if (timeout) {
 		sk_reset_timer(sk, timer, jiffies + timeout);
-	else
+	} else {
 		/* if sock_put calls sk_free: avoid waiting for this timer */
-		entry->timer_done = true;
+		spin_lock_bh(&msk->pm.lock);
+		/* the userspace PM can re-arm the timer under pm.lock */
+		if (!timer_pending(timer))
+			entry->timer_done = true;
+		spin_unlock_bh(&msk->pm.lock);
+	}
 	bh_unlock_sock(sk);
 	sock_put(sk);
 }

---
base-commit: 7c657fa227573077d60ca007b67e6f68fdac426e
change-id: 20261221-mptcp-pm-add-addr-timer-done-a9bb1b0cb75e

Best regards,
-- 
Sergio <alb@metnir.com>


