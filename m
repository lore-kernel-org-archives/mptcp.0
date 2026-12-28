Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798483923;
	b=efJRTZRO4W9aV8hnmzJdRWxISBPJ3Ok9dDaNFg4LjKhCs9set21l+QAWKqr/YZawyeDG
	 D8+LGsJ9aOfS5+Fb/4T51olFDVK4UF5qtgVE/GAM3WB0RF4KSJowpN6Ein8ZWljWMLr/c
	 bz4c6AB5IBFHQVKfFQ4OOTWj9eDHmOP6XPltlpjSzzOGuPAGh2hFk1tP4IXhkN5jKfuMr
	 80DqPzvEyFpiWurbKDLeUspCi1DCC9LdUzj/lVAzi8yn+5YxA1f7sKL93v0n+dbZEnIDi
	 c3aetGbDVi+sShZxC56lSWPc6Wo7iBG59Zb5zgOkbCFJ2bfOEP1rZbYRGBn3AbBmVtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798483923;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=8T0RwBgtTPA8AEWLxmsfb3Bxeh5SYgRqK5YYvXsTE80=;
	b=dOqHQwNW2RRTed8k6oiWGsG5VnkJdBS5PebNxXW/yk6w0vIZHxdr2kAi8Z13Z1/y0vIB
	 cRSk7COXsK+i2H8MuxtP8WYyoxedUxwAxt0M/vxA/FBL6O/ZRFQPrGwWx2fFm9VLucpX5
	 kT05GC35bzE+4Yxx0jt09YvBlAptcKkZINVp5N4nsEdNe5qrhrTjFYMv/SAjpBb4tuYbq
	 FkkuSUnMWYHy1LIS6Roux2sAng7mDN3GJ8qrFzsOXdSr6i/nMePNujeTvE9Q7Ylqplopz
	 PLKYAlcELgk/cSo68O4c4lVtAHh4Pci+jrSoI3+dF+V2wcQrewlexEY9D6KmqU17B0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNQr6EwQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67444606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 18:52:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNQr6EwQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 771171F000DA;
	Mon, 28 Dec 2026 18:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798483923;
	bh=8T0RwBgtTPA8AEWLxmsfb3Bxeh5SYgRqK5YYvXsTE80=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=eNQr6EwQOwn4ggoXizGQyFT97TYGIrCh3Elowmq/gctQn0ur5t1hR8Uci/Dl132Pq
	 oV/Z4YQX10Xbosc0ViX/HubrcbZQxg/qB+hdWY5ywjT4wHTDaZtbH2Vd/QKD+v4PjJ
	 BaHpF5zFTgNfRHnUr8bUw38acqcAGIu4lGgm0lv/RBGN6zH+fp+/fdsFAn9GbNeHYP
	 kmaZsLx/Rdp/j2uzGG2VReRQRpFAGsx4XJREBQzkzW9HsfLbPn1sBXhQGAt8I2LoKi
	 qflaTfGywwZhOWlCeXlp+v0On3UAa9jjmruviW7Pjtzo1ymxQ5uCw3yWh2bttFPol0
	 i5fHnk1iOAGQQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 19:51:51 +0100
Subject: [PATCH mptcp-net 1/4] mptcp: grow rcvbuf before dropping data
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
Message-Id: <20261228-mptcp-rcv-small-skbs-v1-1-1975cdfb2435@kernel.org>
References: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
In-Reply-To: <20261228-mptcp-rcv-small-skbs-v1-0-1975cdfb2435@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Pierre-Yves Le Borgne <pylaterreur@gmail.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3651; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=9/r6hIALj8860RwbfKaakZe1AxIzQfOXgKtJuboXwo0=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKN1p/dER7/Y3nhnB4hAeeTYSW7td/uqXwWuvHIp6Mvz
 k2RXByZ3lHKwiDGxSArpsgi3RaZP/N5FW+Jl58FzBxWJpAhDFycAjAR/n6G/6lxVvPrH5pOrb/7
 e7/PuzfyzR2NVSF33zKVrvncEW2RoMDwT3F25PGpkfFpM+b7cIgG3PDPLo7SWqFpzTTnnOXpN8c
 8WAE=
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
tcp_rmem[2].

Fixes: e0e4d56b0505 ("mptcp: explicitly drop over memory limits")
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/651
Signed-off-by: Pierre-Yves Le Borgne <pylaterreur@gmail.com>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Notes:
- Patch suggested on GitHub, written with the help of an LLM according
  to its author. The code has not been modified, only the comment and
  the commit message have been shortened.
- Sashiko: the buffers of the subflows do not follow this one, they are
  only raised by the autotuning. No impact has been seen on the bulk
  data sent later, also after an outage on one path: the autotuning then
  asked for more than what had been set here.
- The backlog, used when the socket is owned by the user, has its own
  limit, not modified here: drops have only been seen there with
  SO_RCVBUF.
---
 net/mptcp/protocol.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index abaacbfbf07c..d449ff02a7dc 100644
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
@@ -297,9 +298,25 @@ static bool mptcp_can_ingest(const struct sock *sk)
 	       __mptcp_check_fallback(mptcp_sk(sk));
 }
 
+/* "Inspired" by tcp_clamp_window(): avoid dropping data already acked by TCP */
+static void mptcp_clamp_window(struct sock *sk)
+{
+	int rmem2 = READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_rmem[2]);
+
+	if (sk->sk_rcvbuf < rmem2 &&
+	    !(sk->sk_userlocks & SOCK_RCVBUF_LOCK) &&
+	    !tcp_under_memory_pressure(sk) &&
+	    sk_memory_allocated(sk) < sk_prot_mem_limits(sk, 0))
+		WRITE_ONCE(sk->sk_rcvbuf, min(sk_rmem_alloc_get(sk), rmem2));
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

