Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201498;
	b=SEtqnXAiEQC5wj1Ly4HhN0pi7TjWowaTOuDiQoERuTwphSSHTJ4SoVTNG1Ltljfvvu1K
	 oIZ6WScj+NsVY3H2sGK+7cUJjk3Be2JTu9Jty33KPe1YmLE9eySroCkO7DgKUrWRUMUba
	 yPvH2h6F0eCKjLjajaMwJRqhnw1IIAaCL/fc6Ndpxm57CGYCrFeez2BbBzvZi7bbeM5RZ
	 LbWTUFbnuQjPaM4sxOwGU4XS/3uVJjFSVgHdg89lf9nVuVylUy0vCmp2TYwMyEr5TcR8C
	 AzEjW2Y8QE1WXMLuo2QOq2q9IPtUX1Cl1NigsUSOhz01IbA5jsEig9kcnaGxfhVXU1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201498;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=mN5+ahl+hdJ93LjY7FICTNxcQA/t9sVKVFkV97gs+/c=;
	b=2QZ1COwx755zIAwAvIXdA06FMAmIV4FJsC5fZvDzNWsedb8LCzqGUpmOtvwI/2PWMqB3
	 c7gV0qRf+D0rLrg1HdskkXEOnVPKycJXZfM5FCKD1YYxinTRwbZXOaUwJXe3oFtE4rpDA
	 912BPCMBZz+Xuvvm0tmthene6CU6bxNoFSRErwp7fcE2hCNQBadGhCszQdbvBkqEll1hQ
	 aG0E7yQwYfK42Of+xZD0WIJX7SqQls1yoRSFacKkIoM9h6AGIVz225LQfzyIvLUrqY+Ai
	 GDP/AhH1TZBWGgIvFYNLNX9jtRFHiGwWddgRfeq2AOUlcnRcjgYwDKTfGvk75eDHx8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeLm3mUX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF14606A31A
	for <mptcp@lists.linux.dev>; Fri, 25 Dec 2026 12:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AeLm3mUX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 902001F000DC;
	Fri, 25 Dec 2026 12:24:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798201498;
	bh=mN5+ahl+hdJ93LjY7FICTNxcQA/t9sVKVFkV97gs+/c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=AeLm3mUX41taY0cThWslDsbSiDY+OlN4GnY6BkOy7GvW0kzkAEkM2N/IL9p/MzlED
	 SVaTUtQjfdmcLeubV8BrfSt4p7nMCQ9irrxgRKHl4vYA27Ldwf9u5x5iOylCajz1PW
	 vR/b71YMDjFiq2sz+ZXURC+xxMsGh6RV6skNCfiAJpQI65o+CczTMgGnKp9h3+NrHO
	 +/Mz3BX1b8KSH3nI4uny8Erb/E0jk1x2NcEQ6R8uQnQbhR9frTx1dy+nXAMcOCfBkD
	 mQAzLSvRnQRCmdV8b5EEs7fMtsb4MBVwmFqweqq6sAqxNiekUCfRdLU/gY8oK2UFc5
	 D5CwJMVwhKw7w==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 25 Dec 2026 13:22:19 +0100
Subject: [PATCH mptcp-net v3 15/19] mptcp: pm: tolerate extra_subflows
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
Message-Id: <20261225-mptcp-cmason-fixes-extract1-v3-15-1a7bf2a84b41@kernel.org>
References: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
In-Reply-To: <20261225-mptcp-cmason-fixes-extract1-v3-0-1a7bf2a84b41@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Tao Cui <cuitao@kylinos.cn>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5276; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ZeZvagEiDDQ6SCTcAPTQqcaKNtYFJ6QlZPRnB8XGz2U=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLL1EtoTC69vE4y6MpvpUNzj3dN+Vce4ODIYP+3sqfGOd
 PybsN2po5SFQYyLQVZMkUW6LTJ/5vMq3hIvPwuYOaxMIEMYuDgFYCIRcxkZljc5uaydUen0LFVD
 nuM5awf/fU12U71dz/bfPanVOL/iOSPD2qisaWc3PXEpvf4rbP6/A/lFy9bXL5/kHJ0SsPEH+7t
 PbAA=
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

Note (Clashiko): two other issues with the subflows created via Netlink
are not new, and fixed by patches 9 and 13 from this other series:
https://patch.msgid.link/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org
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
index 289a9235533f..9b0abbc6ad4c 100644
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -1295,8 +1295,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct mptcp_sock *msk);
 /* called under PM lock */
 static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
 {
-	if (!WARN_ON_ONCE(msk->pm.extra_subflows == 0) &&
-	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
+	if (unlikely(msk->pm.extra_subflows == 0)) {
+		/* the counters might have been reset by a disconnect */
+		if (inet_sk_state_load((struct sock *)msk) != TCP_CLOSE)
+			pr_warn_ratelimited("extra_subflows underflow, msk=%p\n",
+					    msk);
+		return;
+	}
+	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
 	    mptcp_pm_is_kernel(msk))
 		WRITE_ONCE(msk->pm.accept_subflow, true);
 }

-- 
2.55.0

