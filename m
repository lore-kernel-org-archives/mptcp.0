Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102461;
	b=mLRFNvL8Yb3NZSW4WSWgxSVNhvzm/5CEQrrh5uKci1yp/yrpYJP+ZR3bpHsxVCOz+Aoc
	 Au1M2ZZtaDWPPY4YnTbIFVzvvedjaHU6z/QnkyfoZ0LFEvk5vdfLafzjBn9T/OI6MkBnr
	 +DrkTzA1zKPXuNmpXjpZ/je/hu5wHssQphSRrla7wbtqqtAmmMQeZqDTjPlgnDPzEmGDc
	 2W0qWqpph9MdlDVnOyNMSNm5jvjqjAhQKbBuAw/jPXDkex75cr/srQsfzREHEO8C/6Bvl
	 7XogukrAt+Y6J+h6JmuZ5DR3xuX3sbwXvi6+PevUoICgMGL1itn6GETy5/0wc1/ShGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102461;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=HXc8McMaH2yIExvoqtj/3lUCMjrwubEYKnlYCbHrYFs=;
	b=tGxndxCImR0IttY/3KxUVWJiexKtcTY94e9qavlLLoHTzh+/ylV+egMzfllKYmUfX9EO
	 Rop5gk8gsUt+K2sg292PvYN11VF+jHel3ZZjRQxqNPJb6PMHHuh4nC7PUrx18HYOp589P
	 opRaC+dM7enVc1+3hQiTSZU25p9sQOBgMmQ3aqMiZMZESWQygjGV1+gCGUlMTdv4OiZi5
	 sKwYgqgwUhaWiDnlx7uuPpfpBJRgOY9DTMXin9yTdywdxr4rIGVa2mbGOLhr3DZ/7qOS2
	 Gk7AUzfvAEauta6ZWdLE3eI21wCgGZmSKXLnS3vbQIUiRGHJV/d1BiDTLWBZBPOkwmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKDiNQ6i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3F26606A31A
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HKDiNQ6i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4BFAC1F00924
	for <mptcp@lists.linux.dev>; Tue,  1 Dec 2026 05:21:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102461;
	bh=HXc8McMaH2yIExvoqtj/3lUCMjrwubEYKnlYCbHrYFs=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=HKDiNQ6iLm8HJLXF/0T0baSXC40EdSmj5UGEmGa2MlpZKnIwMgy35I3rTR9kF1bs8
	 lo+/3SH4crX2YglRy0G9Tby29s5OjWBeQU6VCOojf+OXt6HcGs7WCSW86Q86OYYXVv
	 PgDHKGMGCuhMiyUGZ+qZTm6TkDkUg/mJLZgs9/yX2c19AYdA231YxcEOXXJD3cDp7h
	 SGgzvMWtiRRc7+InK67o1Ddom1Ys7y9b5vK2bpZgL0mjKG/yqTQ9g2IzGs43qmGM4B
	 6WqI15YUivDXZG7EiDtSz0QvW/n9u9bi/W1VgT+JzLMvCdtTznZ1zwAviHW+Ep2ZMY
	 qzw7fleqk7K+w==
From: Geliang Tang <geliang@kernel.org>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-net v6 4/5] mptcp: fix TFO SIOCINQ overflow in mptcp_inq_hint
Date: Tue,  1 Dec 2026 13:20:48 +0800
Message-ID: <9cb018944482b1625b02935a0bdc042cf8328501.1796101973.git.tanggeliang@kylinos.cn>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <cover.1796101973.git.tanggeliang@kylinos.cn>
References: <cover.1796101973.git.tanggeliang@kylinos.cn>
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

On passive TFO the head skb's map_seq is -skb->len, so mptcp_inq_hint()
computing "ack_seq - map_seq" yields iasn + len, usually >= INT_MAX, and
SIOCINQ/FIONREAD/TCP_CM_INQ report INT_MAX. This also breaks receive
buffer autotuning via mptcp_rcv_space_adjust().

Use mptcp_data_avail() (bytes_received - bytes_consumed) instead. Add the
FIN byte (+1) when SOCK_DONE is set, or when not in fallback and
mptcp_data_fin() reports ack_seq caught up; the fallback path is excluded
since subflow_sched_work_if_closed() sets rcv_data_fin on any subflow
close (including RST), which would count a spurious FIN byte.

Fixes: f03afb3aeb9d ("mptcp: drop __mptcp_fastopen_gen_msk_ackseq()")
Co-developed-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
---
 net/mptcp/protocol.c | 20 +++++++-------------
 1 file changed, 7 insertions(+), 13 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index c7c65ba86b3f..c400c6edd034 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2487,22 +2487,16 @@ static bool mptcp_move_skbs(struct sock *sk)
 static unsigned int mptcp_inq_hint(const struct sock *sk)
 {
 	const struct mptcp_sock *msk = mptcp_sk(sk);
-	const struct sk_buff *skb;
+	u64 hint_val = mptcp_data_avail(msk);
 
-	skb = skb_peek(&sk->sk_receive_queue);
-	if (skb) {
-		u64 hint_val = READ_ONCE(msk->ack_seq) - MPTCP_SKB_CB(skb)->map_seq;
+	if (hint_val >= INT_MAX)
+		return INT_MAX;
 
-		if (hint_val >= INT_MAX)
-			return INT_MAX;
+	if (sock_flag(sk, SOCK_DONE) ||
+	    (!__mptcp_check_fallback(msk) && mptcp_data_fin(sk, NULL)))
+		hint_val += 1;
 
-		return (unsigned int)hint_val;
-	}
-
-	if (sock_flag(sk, SOCK_DONE))
-		return 1;
-
-	return 0;
+	return (unsigned int)hint_val;
 }
 
 static int mptcp_recvmsg(struct sock *sk, struct msghdr *msg, size_t len,
-- 
2.55.0

