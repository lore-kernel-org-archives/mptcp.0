Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872874;
	b=bKvLEPZk6/PEWxO3VABf2qd861Ti5hAQ1nb3Cr2umLxENvBfONwHfGtWLnQnBznUuXfL
	 1Hl4W2X/8Ddk8fYhMvZJYygLgdEXgDKzksM0TosRQsOBZq7yN/SnetKt/5+UxipBAU5Cn
	 NOOnGyUasmPVYqdep9N97RGtQJF8vZidzoYGD97VwhFoq66NQO6mQ6Cq3eGKaA+PZ12+x
	 vfRTDdylq6iT0Z3NRVbV1nplJR3cmAix/jbfruQ/SN+86smN+73OIfxGdmBGK29Kxq+Oh
	 k1z2p5tv1zYXds6Mgdokcze/F0ejWpJW5mJEimmB0VtHX1L/xzqAUlJ1BG0GhYka56Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872874;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=30rZ1UaXuvbyFzcw7weKixxzaqRpoTEI5kUgXLphlO0=;
	b=EODqrA5Qiml9PyndWdFf1UEoRM1U4MbgSFd3VqFCprcDLdW/Av1uBA06BHdOjQwGzdkb
	 odpGwoh1Tg1vXL5ZifPUoa4s35R7Vcq7jVC+GqdTcxzLl7o31j+JolQtqAEIlq96iIJaj
	 3K54NwOWDG5jmwFOjizVVoxT7IQj4VrU6r1WTjpqS3/EIVitMrKbKIefZRHXlXeKtyOwL
	 OxeNh5jB2YnjtAD0uyIP2W7BZOvRFWljQJ+SnTFLYyR4bY/zAcDVd1E0o+XM3iEs78wLA
	 eTD/r4S609dimWjfVqlZ+785BKe5puGruhItWs+htKKNPUFmw13hHRs06tmdCgXbW9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jylGgZvC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DD04606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jylGgZvC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90BDC1F00A04
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872874;
	bh=30rZ1UaXuvbyFzcw7weKixxzaqRpoTEI5kUgXLphlO0=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=jylGgZvC37eOJ+9jOo9EE/fpdBeZmW82Y69xUCSHO1frtvs8R6KuSBOReW0JLjbnW
	 KjZ+9paZtXa/DhCwFZlaPr7xnaYfqCMuZiXmnkiXGFB0KCmwucTp9AdeVy6oDW26xz
	 NdbZcuuYfs2pcFRNGUUC4fUkIKA74/sGcuNl+19jzRlX0MF8GASy0dzR614MW7n1Rr
	 iWUChr1+HTQc3E3RpecFB26znUO9K/af6vO7gPWGq4loug0ng1PyWSRXgFKfhyBl6W
	 oV/TA5OpZlkfkvijealqTKovdTC84mRzKl7Y81HqWCNIYdxwBKB7tlwPMAwtICSyKc
	 j8b7gPnkHpEYw==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v15 02/14] mptcp: use local variable subflow in sendmsg_frag
Date: Thu, 10 Dec 2026 11:20:55 +0800
Message-ID: <2bb28ae657cc0f930126df6789b58d0dd22fad51.1796872674.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

The local variable 'subflow' is already defined in mptcp_sendmsg_frag(),
but some places still use mptcp_subflow_ctx(ssk) to get the subflow
context. Use 'subflow' instead to avoid the repeated calls.

No functional change intended.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 6238acd1e640..8e710d09e3b3 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1487,8 +1487,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 	/* Once the infinite mapping is sent, the MSS no longer includes its DSS
 	 * option: send it in a single segment.
 	 */
-	if (unlikely(mptcp_subflow_ctx(ssk)->send_infinite_map &&
-		     !mptcp_subflow_ctx(ssk)->old_data_pending))
+	if (unlikely(subflow->send_infinite_map &&
+		     !subflow->old_data_pending))
 		copy = info->mss_now;
 
 	/* after a fallback, the subflow got all data below snd_nxt already */
@@ -1599,8 +1599,8 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	/* old data mapped again: no fallback until acked with MPTCP opts */
 	if (unlikely(before64(data_seq, msk->snd_nxt))) {
-		mptcp_subflow_ctx(ssk)->old_data_end = tp->write_seq;
-		mptcp_subflow_ctx(ssk)->old_data_pending = 1;
+		subflow->old_data_end = tp->write_seq;
+		subflow->old_data_pending = 1;
 	}
 
 	/* on skb reuse we just need to update the DSS len */
@@ -1612,7 +1612,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	memset(mpext, 0, sizeof(*mpext));
 	mpext->data_seq = data_seq;
-	mpext->subflow_seq = mptcp_subflow_ctx(ssk)->rel_write_seq;
+	mpext->subflow_seq = subflow->rel_write_seq;
 	mpext->data_len = copy;
 	mpext->use_map = 1;
 	mpext->dsn64 = 1;
@@ -1623,7 +1623,7 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 
 	if (zero_window_probe) {
 		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_WINPROBE);
-		mptcp_subflow_ctx(ssk)->rel_write_seq += copy;
+		subflow->rel_write_seq += copy;
 		mpext->frozen = 1;
 		if (READ_ONCE(msk->csum_enabled))
 			mptcp_update_data_checksum(skb, copy);
@@ -1635,11 +1635,11 @@ static int mptcp_sendmsg_frag(struct sock *sk, struct sock *ssk,
 		mptcp_update_data_checksum(skb, copy);
 
 	/* the infinite map implies a fallback: wait for old data acks */
-	if (mptcp_subflow_ctx(ssk)->send_infinite_map &&
-	    !mptcp_subflow_ctx(ssk)->old_data_pending)
+	if (subflow->send_infinite_map &&
+	    !subflow->old_data_pending)
 		mptcp_update_infinite_map(msk, ssk, mpext);
 	trace_mptcp_sendmsg_frag(mpext);
-	mptcp_subflow_ctx(ssk)->rel_write_seq += copy;
+	subflow->rel_write_seq += copy;
 
 	/* if this is the last chunk of a dfrag with MSG_EOR set,
 	 * mark the skb to prevent coalescing with subsequent data.
-- 
2.55.0

