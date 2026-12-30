Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621958;
	b=Cx2136Cuuh5n6wvo4yhwulWmEQLkEhVuovnZupmjZ2w+xhnuGDq1QUfLjS63jqQcO/G3
	 6JRpIvZyDdz5PRwkQQqaIaEtHzBuHctePPNkl3mgWKN8kJ43H8uO/lUvqPdbZHlwpAYtr
	 4/svUxO5uWy9G6dpUDqR40L9s1HooCK5lokuhxWmieJMhi066TcdR8i1SImaTRrJACATd
	 5GT2rKqjNNDgJ5E5WfFA3SlAQD/ulmTKOi5lyNYhsKeYlDtF/lvanWiMbnzg+o9UqJfg0
	 axwGVctLv+OyRCn1g0V5Bmgr7WWxNkclAZtrfX7B40NKG/SBNa/08caEdSDvKl3EZ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621958;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=oMKc8AQqDaAZeiugl0dMayaW9Ql0T5Rq9Eh9z7tG3Xc=;
	b=TBF512PaMw++bzTLOpcDlB0zooJK8VW+WiA/sYKPHVk/9tJl96VVlfHKA9TCh8XNjVAb
	 ezQ6SOJfZWRR6+IIkEn0LjKMtBB+QjVZXP8t7TEzMLGJYbPrI+yK5HYyIKvYYwotP/x84
	 W2Gj6GrfeoXBwBipdRzDm4tug+qH+TB/pdW/g4NTo3XQYRyTr5450gpDyOV747COuiKLm
	 q40nG+w7QVH7224r0ImknJvEKbi3/tqzZoaNL1vnRVCmvPMkFyAVWmzvogtX3LuLEhkqI
	 7QKzChE4ZiCN33abfnfggthZmY3unD6VpKXh9UWOSbNXxDxk+I8e+QIpfxAeiSgdBqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSowZZXI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF5B2606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 09:12:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CSowZZXI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4231B1F000DB;
	Wed, 30 Dec 2026 09:12:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798621957;
	bh=oMKc8AQqDaAZeiugl0dMayaW9Ql0T5Rq9Eh9z7tG3Xc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CSowZZXIciWSNTjjXSIjifO5/IGWkA++9cwQadgDaa4StM9CaTs1tSKjtgIr7hvGT
	 oj9oF8OZQ6PAwVy8xgTPxFoyZLOSLN3xb9iWvlQ6nHuNcXO1xiOKmh46Hfj3QFUYql
	 5QXHnHusjsQIAulYIXNhQQr2T8TZLhCotr0bh01+/LNva/ltPebj8G5AYqjoUoxtb4
	 qmcPXPeFI2QWZAwDmPuCkdI7LfOBct6BLiLkDsle5FBGWKbxBk/KGz6xo1FD5caLmW
	 c7sI7Xa10+PvDYA3taNSK+yJGQ1gO4VFehgoUXvAwSZDxTWvnZXrEiz7AsKBMISyFv
	 CtYPYUIgFwCKg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 10:12:16 +0100
Subject: [PATCH mptcp-net v2 1/8] mptcp: grow rcvbuf before dropping data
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
Message-Id: <20261230-mptcp-rcv-small-skbs-v2-1-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Pierre-Yves Le Borgne <pylaterreur@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5278; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=ZWhic7Z+4d3lqHldYo8mh/NTCT0brCPK8XcEyGTSUCQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNTv3d+VGDUSdl8yf5p8cfCz4UjOrkrshd5VO6YY8Kd
 +izbcobO0pZGMS4GGTFFFmk2yLzZz6v4i3x8rOAmcPKBDKEgYtTACZi94Hhf9Faq5L7PSmr8ySv
 3b57b3lZrd2Eu8ePaV5I0MrxStspdIOR4eCNb9wWk/4xLL92yjPUvYm71+zi1c2nr6SeafT6OeW
 VAx8A
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Pierre-Yves Le Borgne <pylaterreur@gmail.com>

Since commit e0e4d56b0505 ("mptcp: explicitly drop over memory limits"),
an MPTCP socket over its receive buffer limit drops the incoming skb.
The subflows have already acked that data, so only a MPTCP-level
retransmission can recover it: at the next retransmission timeout, one
data fragment per idle subflow.

The announced window is the free space in sk_rcvbuf scaled with the
scaling ratio of the subflows. Data that comes in small skbs needs much
more memory than that, so if the reader stops reading for a while, the
data the peer may still send within the window overflows sk_rcvbuf and
is dropped. The same can happen without a pause, when out-of-order data
is waiting for the one from a slower path.

A VPN tunnel carrying a download over MPTCP hits this within seconds:
the client sends each tunnelled TCP ACK in its own 82-byte TLS record,
and the server stops reading when its send buffer is full. A pause of
95 ms was enough to fill the 128 KB of sk_rcvbuf with 13 KB of data, and
to drop hundreds of records. The tunnel carried nothing more until the
VPN's dead peer detection reconnected.

TCP, in the same case, raises sk_rcvbuf to sk_rmem_alloc in
tcp_clamp_window(), up to tcp_rmem[2], unless memory is short, and keeps
the data. Do the same before pruning the out-of-order queue: these drops
are then only possible when memory is short, with SO_RCVBUF set, or at
tcp_rmem[2]. The backlog, used when the socket is owned by the user, has
its own limit: see the next commit.

After that, the autotuning might not have to raise sk_rcvbuf any more.
The buffers of the subflows still have to follow: if not, their windows
would stay small, and limit the throughput of the data sent later.

Fixes: e0e4d56b0505 ("mptcp: explicitly drop over memory limits")
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/651
Signed-off-by: Pierre-Yves Le Borgne <pylaterreur@gmail.com>
Co-developed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v2: the buffers of the subflows now follow the autotuning
    when sk_rcvbuf is already big enough, and sk_rcvbuf can no longer be
    lowered by mistake. (Clashiko, Sashiko)

Notes:
- Patch suggested on GitHub, written with the help of an LLM according
  to its author.
- Without the modification for the subflows, a bulk transfer was limited
  to 13 Mbit/s instead of 94, with an RTT of 50 ms, after a pause of the
  reader while receiving messages of 1 byte.
- The estimate of a subflow can be bigger than the one of the msk, e.g.
  with a bigger MSS: this is not new, and will be fixed by "mptcp: avoid
  underflow when growing subflow rcvbuf", from Lin Lei.
- After having raised sk_rcvbuf for small skbs, SO_RCVLOWAT might not
  raise the windows of the subflows. This is the same with TCP, and the
  autotuning does it when this data is read.
---
 net/mptcp/protocol.c | 27 ++++++++++++++++++++++-----
 1 file changed, 22 insertions(+), 5 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index af757fec53a2..bc24c6354e2b 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -18,6 +18,7 @@
 #include <net/inet_common.h>
 #include <net/inet_hashtables.h>
 #include <net/protocol.h>
+#include <net/proto_memory.h>
 #include <net/tcp_states.h>
 #if IS_ENABLED(CONFIG_MPTCP_IPV6)
 #include <net/transp_v6.h>
@@ -214,7 +215,8 @@ static bool mptcp_ooo_try_coalesce(struct mptcp_sock *msk, struct sk_buff *to,
 
 /* "inspired" by tcp_rcvbuf_grow(), main difference:
  * - mptcp does not maintain a msk-level window clamp
- * - returns true when  the receive buffer is actually updated
+ * - returns true when the subflows have to follow along, also if the receive
+ *   buffer is already big enough: it might have been raised for small skbs
  */
 static bool mptcp_rcvbuf_grow(struct sock *sk, u32 newval)
 {
@@ -240,11 +242,9 @@ static bool mptcp_rcvbuf_grow(struct sock *sk, u32 newval)
 	cap = READ_ONCE(net->ipv4.sysctl_tcp_rmem[2]);
 
 	rcvbuf = min_t(u32, mptcp_space_from_win(sk, rcvwin), cap);
-	if (rcvbuf > sk->sk_rcvbuf) {
+	if (rcvbuf > sk->sk_rcvbuf)
 		WRITE_ONCE(sk->sk_rcvbuf, rcvbuf);
-		return true;
-	}
-	return false;
+	return true;
 }
 
 /* "Inspired" from the TCP version; main difference: stop as soon as the MPTCP
@@ -297,9 +297,26 @@ static bool mptcp_can_ingest(const struct sock *sk)
 	       __mptcp_check_fallback(mptcp_sk(sk));
 }
 
+/* "Inspired" by tcp_clamp_window(): avoid dropping data already acked by TCP */
+static void mptcp_clamp_window(struct sock *sk)
+{
+	int rmem = min(sk_rmem_alloc_get(sk),
+		       READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_rmem[2]));
+
+	if (sk->sk_rcvbuf < rmem &&
+	    !(sk->sk_userlocks & SOCK_RCVBUF_LOCK) &&
+	    !tcp_under_memory_pressure(sk) &&
+	    sk_memory_allocated(sk) < sk_prot_mem_limits(sk, 0))
+		WRITE_ONCE(sk->sk_rcvbuf, rmem);
+}
+
 static bool mptcp_try_rmem_schedule(struct sock *sk, const struct sk_buff *skb)
 {
 	if (!mptcp_can_ingest(sk)) {
+		mptcp_clamp_window(sk);
+		if (mptcp_can_ingest(sk))
+			return true;
+
 		mptcp_prune_ofo_queue(sk, skb);
 		return mptcp_can_ingest(sk);
 	}

-- 
2.55.0

