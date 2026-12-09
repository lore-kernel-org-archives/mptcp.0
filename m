Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799436;
	b=XPnuP+Jmh5hQOlTeccvFi00iHvXgErx0ndwNgKhK+t6U3/dmKOkIq5b3hBRyxCK6KOdU
	 kysMy5QGoW40Rz+pex49G6ebSWKzZpu4uPgtuFDv7UrwhAYblmRs2yV5BUSVZ7jVL2NCu
	 SuLESNgGzxy/W7xRH4ghztabdxOixWhlJ4QgFbys8u485SNzmI3TL6CZTo0sBweRO0EEr
	 hOHfVGlhv+RnLv/ftw+9LvJNpMF9Ch/tnzXXy2KEsg4sr7L4SVc5BiN44sK6wXVZzG4hk
	 fVGfEC59WxTG+SJk7XpIOH6Sjer9O8M3/21JM6M4ILHC1k2sYoh93/JDgzx+SZT37Cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799436;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=30rZ1UaXuvbyFzcw7weKixxzaqRpoTEI5kUgXLphlO0=;
	b=r9orN/btmVi7umuQmNv+1lBZ+AsZDH6YkLCCSH1zSeQFYpnHOynV5ei5hsszDujVqEuS
	 kY1Qf2SYcLGcRHlkKtOG1XXjsWegLaKC2d0yOFmGQQvswsjdVWbxHsmi3RDhm6uNjbJOg
	 ajbvzDM3URRRFjSG8FqR0LmldlA5Wgo/kWM4Z8NxAQqkgeQrFz0QlQHqG1hEI+SAoOqEC
	 IjdQgqEp4SY33lz9sy8Z1tvZH/SH9ZsKH1KG9Ab51kjD3t1XjFQ87a4y+zA8JPrMkvCMs
	 QFszb26PNkgR0Kv2CaA2hXbh4Sh58RHzfN0uwmscCniwZHc6e1CFwFNOJfg0uT0lRYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRB+wDOz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B11606A31D
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GRB+wDOz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38891F0092B
	for <mptcp@lists.linux.dev>; Wed,  9 Dec 2026 06:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796799436;
	bh=30rZ1UaXuvbyFzcw7weKixxzaqRpoTEI5kUgXLphlO0=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=GRB+wDOzgOeY7RbERrUnZJtdLSFKtMz9L9L2joUktYAUtiOxYS8YG4KDuxOuJ+zMO
	 gERHlfp0hPlvjhEWHzciihtDbJLaMupRD3rr2LDZzrjvh5bFrGeJHHutcomogkSIS+
	 1FhjSQgcaxW40vgzwlOOAqrlE4cWayqQljsGMw9+ipkO7Jjs0ZAnebRs/FJZPOXke8
	 dGna5wnHjcs3rkFT/U6eUZzIjvt2h0VmBBWStWL8NFRdGZljQyQlrpc+PFU9u76Afs
	 V+LWRGrUKPyH8v6qDSOWHUBAa0kkwhglp7Xuq9zOLH3CILrx4T4YkWje6DEpjxgzJs
	 KoyrEIZlssA5g==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next v13 02/10] mptcp: use local variable subflow in sendmsg_frag
Date: Wed,  9 Dec 2026 14:57:00 +0800
Message-ID: <e28e34289fa467f2d7bd3468e96611683b7db2e1.1796798997.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796798997.git.tanggeliang@kylinos.cn>
References: <cover.1796798997.git.tanggeliang@kylinos.cn>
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

