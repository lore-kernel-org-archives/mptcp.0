Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023985;
	b=nliRnjmv0TGERh5iuIPNVVd/0a+QkL8KOjrHaQe7hk7nnObe+grL148KTz9RLSd46OgF
	 1eGUBrtF7ZPqt3MrVoBOiW8P6ufH4shrnpEIoyobvH/pvzU/IvLqOhpEaVLBtKri6tLhk
	 1g3a0l1xLHFNQRa/wFGT8YnOClbBaOmgZYtv63/FNAQ+6zEE5gD5/YJKsatZtbgmTALD2
	 3h8OZ8hEEqlXjoEyYT0F63FrGf9q6VDIhyRJliHZpni9hfgcBdzQ+eBWdLONTvBNXUZ0S
	 Eev4kLZaWvzsEkiHFE8bhKuLZXAIOAQ94Qre4VNqywysFOUP5cY6BAA2NZUI2dcphCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023985;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=fRrcltV2ywlgXGpjqc2Es3qxXB4XXBX+Qde4lt2bIOo=;
	b=rF1dt6ZXPMWx8Hj3X0WmBesm7QklPEMwr8Tty0zUDpU8ALVcvVkWVgYD0+/5GIC3f5ng
	 g9UsMm8FhUDL6DEksEu6tJewBjfjV43rOR48Cvjm5OZ4+YvewAM70I+fJ8LbGo13bMd2K
	 VybCCCEq/Y6OcjbKf/C9xzxRq9uuZ2n9BIHeMXQg62c+9UQ+6exME8/NsEIOLnj/V+GJt
	 Tck4C/YD+bFlx9mx5+wgmMxFa2d38vG3F8855MZfYyaxpSMK0vzvlWFZ5hUyCfzF1nmf3
	 IJoIFtrMVJnRAAwPasYj6gS9kvhJBQasMfQ0AlV9wgSxKeIPlDqZWwEqKDETpF2Rpjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDyLBkap;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCD4606A31A
	for <mptcp@lists.linux.dev>; Wed, 23 Dec 2026 11:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TDyLBkap
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B03A01F000DB;
	Wed, 23 Dec 2026 11:06:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798023985;
	bh=fRrcltV2ywlgXGpjqc2Es3qxXB4XXBX+Qde4lt2bIOo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=TDyLBkapSOyNBFsAffbogIoVBbuhqQixqv3t+nhQ/6GFg29RLGVRz8Jeh7U4tAwnL
	 PGPzVTC8r7OHB9ZodbfGPdQI3r4eC+3ZPkeYSFNlGjrm4Bmk2xsX2oWmaHatSor/nT
	 JkgFNr/nis8VQNCEeQHQ6eMtL795Lsmpwy6lM9r3Vti1KdezqmsbKAnAx0KTcJpz44
	 iUsMdVRw4xRNWcTFDPkaLonXqzy75LH5l5/IxcMUgppDFiCgitOvARs+DvWQTNCP8u
	 BMvgetAwyntpBA+dq6GUqE/6Dw+05XeHbgtMYSlw66hyVMLxATFRZsfGX1SbNRUh2p
	 f+//jwim/886A==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 23 Dec 2026 12:05:23 +0100
Subject: [PATCH mptcp-next v7 3/9] mptcp: no longer fully_established after
 a fallback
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
Message-Id: <20261223-mptcp-reset-mpj-early-v7-3-b2675bf64324@kernel.org>
References: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
In-Reply-To: <20261223-mptcp-reset-mpj-early-v7-0-b2675bf64324@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: Chenguang Zhao <chenguang.zhao@linux.dev>, 
 Gang Yan <gang.yan@linux.dev>, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2848; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=gZJSVr1/cuutLxs7g0F4Ei91SZNQAGf8rIxaIUMIGKQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLK1V6t1i/UcZWwTfPjhXy77gobn92fe+D1BKHVaQoHlJ
 O6Ni9mbO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACayppvhf9xxF8mnOtp2s9ct
 DOfzZGiP3v2gXZv76flZ3+8cPnrm6HZGhhd/blQeS3l54tT2Wcvzd1dpR7+PWaB2/7+HcA5DBGu
 FAyMA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When a fallback is done, the MPTCP_FALLBACK_DONE bit is set, which is
protected by the fallback lock. That's good, but while at it, the msk
fully established state can also be reset, to easily prevent some
operations.

This is mainly an optimisation to bail early in some situations: with
the PM, or when receiving an MP_JOIN. This is not a protection that
requires locks to avoid races: the fallback lock and other variables are
there for that.

Some effects are visible after a fallback: the userspace PM now gets
-ENOTCONN when creating a subflow, instead of sending a SYN + MP_JOIN
failing later, and the MP_JOIN subflows still being established are now
rejected with a counter: MPJoinNotEstablished on the active side, and
MPJoinRejected on the passive side.

Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v6:
 - Commit message: drop the reset reason: not sent after a fallback.
 - Note (Clashiko): the comment in mptcp_pm_nl_add_addr_received() is
   now updated in patch 1. The MPC endpoint is set before the check in
   mptcp_pm_create_subflow_or_signal_addr(): needed for the half-closed
   connections.
 - Note (Sashiko): fully_established could be set again if another
   subflow is being processed during the fallback: very unlikely, and
   then the behaviour is the same as before this patch.
v4: mention the visible effects, and update two comments. (Clashiko)
---
 net/mptcp/protocol.c | 3 ++-
 net/mptcp/subflow.c  | 2 +-
 2 files changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index abaacbfbf07c..3175cdf9b3ae 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int fb_mib)
 		return false;
 	}
 
+	WRITE_ONCE(msk->fully_established, false);
 	msk->allow_subflows = false;
 	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
 	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);
@@ -4327,7 +4328,7 @@ bool mptcp_finish_join(struct sock *ssk)
 
 	pr_debug("msk=%p, subflow=%p\n", msk, subflow);
 
-	/* mptcp socket already closing? */
+	/* mptcp socket already closing, or after a fallback? */
 	if (!mptcp_is_fully_established(parent)) {
 		MPTCP_INC_STATS(sock_net(parent), MPTCP_MIB_MPJOINNOTESTABLISHED);
 		subflow->reset_reason = MPTCP_RST_EMPTCP;
diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 0352a7ea8960..08b428f9c902 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1731,7 +1731,7 @@ int __mptcp_subflow_connect(struct sock *sk, const struct mptcp_pm_local *local,
 	u32 remote_token;
 	int addrlen;
 
-	/* The userspace PM sent the request too early? */
+	/* Too early, e.g. from the userspace PM, or after a fallback? */
 	if (!mptcp_is_fully_established(sk))
 		goto err_out;
 

-- 
2.55.0

