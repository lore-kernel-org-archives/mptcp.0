Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798044079;
	b=E/VtvI+tEPp8osfa+smbPgVREBb5xL6121G/0MBiimPuqtEXiD+CJ1aVfU6EbEwBtYvZ
	 dWFih2zhLTVv4RAkfptRSS3am6VP6lfnuF08K/eSmcKkSosZ+ilExHcvrzowPfZrKtUCi
	 grE6Uy9MFotTxwra07Xx9rXwGJfBrEmvtiincIFxCEb0q61SGrDV6+5Y2Elp2bVStzTUN
	 QWRUWj7Yn4OdU1R156xFaAcw8S5J+IsEGGQ4lU26LtvpgHM983ixfwDjKXan2s60+H0Sy
	 m1lpAJEXsCd8K0eGl+z+B2azDB3ZElK/UPq8ln3jPF3tKL1kyXL8MRpobwLI9Ypr/WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798044079;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0l6BHhjg4k5RrucNynSSnGPcMvMN+BHdOKtgDnydRhY=;
	b=qjSPyZfiRPxKSbloegl215CI8cNzIiOQa0lozFO3cChd/K3AnvX0H0MtbdKGEyu2NYE+
	 GmfRycuiXLrFRa/h8Qm7o1k8/ITD9iHD+k1Q4vwuUgS5Fj773q3cy3TniXolodnA0ANwD
	 +b4wmuEDbWajFcf1FcHITzBUbnG+dq61YQjYPIQI+sAwhVnk14oT6WTXw5CKeX6aA+btv
	 OAWryRsApZcQ9UkpmtMD2gq94Z+2miWWqXq7ZAXdTTkDhwDx6LCq6h0dshWgjiRGlzS3f
	 NEbhckIJaXccjX81Lw344JBLmztZBnxoeuAcRapyw/TkvxB9WvOlytMTjH9Ooulh2Mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWnt5BNA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5AF7606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 16:41:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NWnt5BNA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31D621F000E8;
	Wed, 23 Dec 2026 16:41:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044078;
	bh=0l6BHhjg4k5RrucNynSSnGPcMvMN+BHdOKtgDnydRhY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=NWnt5BNAXn4wlR+FO2L2JHpW/K30ZYfBrmYOiOMsDmp9A4M0Zgky3l65chS84HOA1
	 IJtlTEIvi1Oreut5d1noYPd3g6h+XONvkoOTO8SvLpvak8AeUvDFxKL8zfg6SC/Ujc
	 RANKpbmNM8inw1b1TZ64rUqAxETm5fk/cdGoy+CtoX6Xa1YOfMG0iTZN+m3wLdh9tI
	 zcqNFGcTYdqD4QvSFoAJXFum1q2gcpMQxPY52HzaoC+F9A93WJ+bYmHsN2ev91PGjU
	 8NuPWgjf/wtK0/fg/TtCJaIhT7S6jy3/VfyeU+b6lNbaTNFOjgqnJEeGJ38bFYz5tk
	 Q0LJyWvghtF2A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 17:40:36 +0100
Subject: [PATCH mptcp-net v2 13/16] mptcp: pm: tolerate extra_subflows
 reset on disconnect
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261223-mptcp-cmason-fixes-extract1-v2-13-92406df01764@kernel.org>
References: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
In-Reply-To: <20261223-mptcp-cmason-fixes-extract1-v2-0-92406df01764@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5008; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=xGUSBRrqujO5RCyoe5Q9dsTWbBDTZVdk9DpA8tA7eUc=;
 b=kA0DAAoWfCLwwvNHCpcByyZiAGsr+Z7IN8m/wbdkz8W1B3Ldbo6rozDz2n2LWblxKwRTV0j+T
 oh1BAAWCgAdFiEEG4ZZb5nneg10Sk44fCLwwvNHCpcFAmsr+Z4ACgkQfCLwwvNHCpe3BAEAwSQP
 Tp3MfR9b+ZVNR+JhOhIyTl2dnp6KCldqw4Os5aoBAKLF8Uq9FqNYQi/ybOZdzIZX4uxSGioHApD
 hjc/grEQP
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Tao Cui <cuitao@kylinos.cn>

The WARN_ON_ONCE() guards added to the extra_subflows decrement sites
turn out to be reachable:

mptcp_pm_data_reset() zeroes the counters when the MPTCP socket is
disconnected, while a subflow can be accounted just before, without the
msk socket lock: an MP_JOIN in mptcp_finish_join(), or a subflow created
via Netlink with the userspace PM. If the socket gets disconnected
(AF_UNSPEC) in between, this subflow is refused, and
mptcp_pm_close_subflow() then finds the counter already at 0, firing
the warning. On panic_on_warn kernels, this causes a panic, which is
worse than the silent wrap the guards replaced.

Via Netlink, take the msk socket lock before accounting the subflow: the
counter is then also correct if the socket is reconnected in between.

This lock cannot be taken for an MP_JOIN: do not warn when the msk is
already in TCP_CLOSE, the state is set before the counters are cleared.
Still decrement a counter that is not at 0, as such a subflow can also
be accounted after the reset. Keep a clamp and a rate-limited pr_warn()
on the decrement sites instead, to leave a trace of any imbalance we
would still not know about.

This issue has been reported by Clashiko, while reviewing the patch
adding the guards. The race has been reproduced with a debug patch
delaying a subflow creation via Netlink after its accounting, while the
MPTCP socket was being disconnected:

  WARNING: net/mptcp/protocol.h:1295 at __mptcp_subflow_connect+0x471/0x560, CPU#3: pm_nl_ctl/159

Fixes: e99c1ca89071 ("mptcp: pm: add WARN_ON_ONCE guards on extra_subflows underflow")
Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629
Suggested-by: Matthieu Baerts <matttbe@kernel.org>
Signed-off-by: Tao Cui <cuitao@kylinos.cn>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: take the msk lock before the accounting via Netlink, to
    have the right counter after a reconnection. (Clashiko, Sashiko)
Since v4: new, Tao's patch from
    https://patch.msgid.link/20260904051150.1196427-3-cui.tao@linux.dev
    only skipping the warning in TCP_CLOSE, not the decrement, not to
    leak the count of a subflow accounted after the reset. The race with
    the join list is prevented by "mptcp: close the subflows from the
    join list": commit message and comment adapted to the remaining
    races. New title.

Note (Clashiko): the reset of the counters without the PM lock is not
new, and handled by a patch for mptcp-next: "mptcp: pm: take pm->lock in
mptcp_pm_data_reset()".

Note (Sashiko): the counter can still be wrong by one after a disconnect
and a reconnection, both done while an MP_JOIN is being accounted then
refused in softirq: theoretical, and without real impact.
---
 net/mptcp/pm.c           |  5 ++++-
 net/mptcp/pm_userspace.c |  3 ++-
 net/mptcp/protocol.h     | 10 ++++++++--
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index 765a8f579a1f..96cc74bda8c8 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -666,8 +666,11 @@ void mptcp_pm_subflow_check_next(struct mptcp_sock *msk,
 	if (mptcp_pm_is_userspace(msk)) {
 		if (update_subflows) {
 			spin_lock_bh(&pm->lock);
-			if (!WARN_ON_ONCE(pm->extra_subflows == 0))
+			if (likely(pm->extra_subflows))
 				pm->extra_subflows--;
+			else
+				pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
+						    msk);
 			spin_unlock_bh(&pm->lock);
 		}
 		return;
diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index f723a134356f..597261238d67 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -426,11 +426,12 @@ int mptcp_pm_nl_subflow_create_doit(struct sk_buff *skb, struct genl_info *info)
 	local.flags = entry.flags;
 	local.ifindex = entry.ifindex;
 
+	lock_sock(sk);
+
 	spin_lock_bh(&msk->pm.lock);
 	msk->pm.extra_subflows++;
 	spin_unlock_bh(&msk->pm.lock);
 
-	lock_sock(sk);
 	err = __mptcp_subflow_connect(sk, &local, &addr_r);
 	release_sock(sk);
 
diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
index dff978f969ee..e55ec76af4f8 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1295,8 +1295,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
 /* called under PM lock */
 static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
 {
-	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
-	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
+	if (unlikely(msk->pm.extra_subflows == 0)) {
+		/* the counters might have been reset by a disconnect */
+		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
+			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
+					    msk);
+		return;
+	}
+	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
 		WRITE_ONCE(msk->pm.accept_subflow, true);
 }
 

-- 
2.55.0

