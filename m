Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353267;
	b=BXiO0GxqgXqU3rB3nzczdL00qtA51FOLbYDzH94beqQw3LS7AM9QKFhOI8LQ6je3oEFI
	 66ut/Am35EtyBx81AKasFWC3j5bhjVTE4grk1Tv+egz0e+BbBLEMyGTnSGIFOwY2guJ/S
	 VJ1SgMIW43dSnBvxiRIi8O1L7EvHXTt1YoePAZKzrzCY1ZEkj4tewxcsbC0wqgw2229G5
	 w0T1LDQeC3s+CqjDqluaNNznxaCjLNIx+rjXhE7Aj4dq5mIKKEvGkKe+3tdlfszkckY3o
	 EA4xsBQwgwi8GJTYEn8Srh8SGTrru1miaLPx1QBodXJcDVYNfOAWJEs2k7PqiNPz5MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353267;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=4xFxg6R8BhSJmBo0LrZGyi8AH8vJy2PRcTCXbm8CAYQ=;
	b=bQTPxUCvNY9tSyg986siVOycXSjvWnc6M7MXqqVNa2mcKfRZ8OVm4bwrSbd1X/rluWRZ
	 tXrWxZAz08ipHDspIjuhbT0+BQM4BImJ1zCzoiNQqML+LoYvm1L6FdN7FELecwN/8ICZu
	 pEoH7vetoUVTMe6pX47rRvKoYhDYBaqlxKnvkxSnrJMDdAoNFpAPyCRiyucrdhq2WkFgJ
	 gE7vGEaRxb8EWqLKh4iQ6Fqf1D9Hpr7RcAtad5TYnru4lHIOszOdfC+KP2elMJv70VzyJ
	 q1MvVC03lJc/ZnmaGmO3etCe6rTLuF0NiFt1Bg/uHFLuKk7ltNS+McMuf97GBxqbXnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWU30SA9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8413E606A31D;
	Tue, 15 Dec 2026 16:47:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BWU30SA9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88EF61F00936;
	Tue, 15 Dec 2026 16:47:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353267;
	bh=4xFxg6R8BhSJmBo0LrZGyi8AH8vJy2PRcTCXbm8CAYQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BWU30SA9fuGzTGH7Op4riKzb2bAg2pu87dYbfVJIek35lh87OO50bwhJGpGHyy2Mh
	 pNVRmLV07+eFSoMUOd84Xo7PDECiHeXlp155OjCIsRCCa+Wz1QS76UgUNohx3Usks3
	 dkkGNR5XadEXpMTL18W60sGkRGshd2/kvLiDwmHjsWzJc2al+U6ci55BR7LwZfm4Bz
	 JCa2ybgMr8ZgUdvf0BQK8BM+EuTMYyVq5gJaafFZTb3xTmEXkKKwT0jDIk98AgYMiL
	 fYoqQ3IlQ9UvmNoPV+b2sGwl8ifSceQsOWZsYm6jpaVwQZnnQrnKbz8NOo3a/BeBPa
	 RNKhqqUzV3NzQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 17:47:07 +0100
Subject: [PATCH net 2/9] mptcp: process a DATA_FIN received with old data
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
Message-Id: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-2-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>, Christoph Paasch <cpaasch@openai.com>, 
 Florian Westphal <fw@strlen.de>, Dmytro Shytyi <dmytro@shytyi.net>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3995; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=oXv0lp8IfVmJmT4gZ3RTr44+OeeRkUusKjpUwxAq3ZQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIV81Wft03aHxZvuPyl24W0j/X8O3QOX/i/xOjbktIFm
 h0NUyXfd5SyMIhxMciKKbJIt0Xmz3xexVvi5WcBM4eVCWQIAxenAEwkbwLDX/F5l24Hh+cdaOzV
 iny4a0/FrtZWHy8m4fad5ZOj7PymzGP4nzHtmvGKI57tAh77P+5PbTx5LqSVe/u+EwzJhsfOnb1
 ezgAA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

A DATA_FIN received in a DSS option with a data mapping, or without data
in the middle of a mapping, is recorded by get_mapping_status(), but its
processing was left to the code moving the mapped data to the MPTCP
socket. If this data is old, e.g. the last data retransmitted at the
MPTCP level with the DATA_FIN, it is discarded at the subflow level, and
never moved to the MPTCP socket: the DATA_FIN is then not processed,
while ack_seq has already reached it. Later retransmissions of this
DATA_FIN are ignored too, as it has already been recorded: the peer
might then never get a DATA_ACK for it, and the reader the end of file.

This issue was causing a subtest from mptcp_connect_mmap.sh to fail,
after a spurious MPTCP-level retransmission from the client
(MPTCPRetrans on the client, DuplicateData on the server). The server
had received all the data, its ack_seq being at the DSN of the
DATA_FIN, which was retransmitted 9 times by the client, still in
FIN-WAIT-1:

  26 ns2 MPTCP -> ns4 (dead:beef:3::1:10023) MPTCP     timeout
  (...)
  mptcp ESTAB (...) rcv_nxt:17234557033099169620 (...)
  (...)
  mptcp FIN-WAIT-1 (...) write_seq:17234557033099169621 snd_una:17234557033099169620 (...) retransmits:9 (...)
  (...)
  (duration 61384ms) [FAIL] client exit code 143, server 143

The root cause has been confirmed with new Packetdrill tests: data is
received, then the same data again at the MPTCP level, with the DATA_FIN
in the same DSS option, or in a DSS option without data, in the middle
of this mapping. Without this patch, the DATA_FIN was never acked:

  dss_fin_after_old_data_server.pkt:23: error handling packet: Timed out waiting for packet
  dss_fin_mid_old_mapping_server.pkt:22: error handling packet: Timed out waiting for packet

To fix this, schedule the worker when this DATA_FIN is recorded, as it
is already done for a DATA_FIN without data outside a mapping:
mptcp_check_data_fin() then processes it if ack_seq has already reached
it. If not, it is still processed once the data before it is moved to
the MPTCP socket.

Fixes: 43b54c6ee382 ("mptcp: Use full MPTCP-level disconnect state machine")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: "mptcp: drop an empty FIN received with a DATA_FIN" is going to be
sent to -net later. It fixes get_mapping_status(), keeping a segment
without data, received with a FIN and a DATA_FIN: the subflow was then
never closed after a reset.
---
 net/mptcp/subflow.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 856bebda076b..712e23d2d7a5 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -1248,6 +1248,10 @@ static enum mapping_status get_mapping_status(struct sock *ssk,
 			bool updated = mptcp_update_rcv_data_fin(msk, mpext->data_seq,
 								 mpext->dsn64);
 			pr_debug("DATA_FIN with no payload seq=%llu\n", mpext->data_seq);
+			/* The current mapping, if any, can be old: not moved */
+			if (updated)
+				mptcp_schedule_work((struct sock *)msk);
+
 			if (subflow->map_valid) {
 				/* A DATA_FIN might arrive in a DSS
 				 * option before the previous mapping
@@ -1258,9 +1262,6 @@ static enum mapping_status get_mapping_status(struct sock *ssk,
 				return MAPPING_OK;
 			}
 
-			if (updated)
-				mptcp_schedule_work((struct sock *)msk);
-
 			return MAPPING_DATA_FIN;
 		}
 
@@ -1272,7 +1273,9 @@ static enum mapping_status get_mapping_status(struct sock *ssk,
 		if (!mpext->dsn64)
 			data_fin_seq &= GENMASK_ULL(31, 0);
 
-		mptcp_update_rcv_data_fin(msk, data_fin_seq, mpext->dsn64);
+		/* The mapped data can be old, and then not moved to the msk */
+		if (mptcp_update_rcv_data_fin(msk, data_fin_seq, mpext->dsn64))
+			mptcp_schedule_work((struct sock *)msk);
 		pr_debug("DATA_FIN with mapping seq=%llu dsn64=%d\n",
 			 data_fin_seq, mpext->dsn64);
 

-- 
2.55.0

