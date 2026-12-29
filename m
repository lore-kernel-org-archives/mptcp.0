Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586919;
	b=KfwWZrFxqSr0MtE8bfZ+sjcpeJi+PoQ8nCCxYclKEVhWiTcE84aO6tA4NGv7dRDNjJbQ
	 JdSpYdWRdBsYC3g6j03Z4teq6eQGfzvPYqHODT7wc07rpAaquHv1WFz/lEFtVM5lOwXuS
	 ageIpVPCE31xSi90cBD8x3hZxb1JxGibJlHqlo6K7xSa0KtoEQJYEPf5xqytaLC0uHGzT
	 E1D+uiqkCNcweA53rhITeomyyEQvvINehjMgAzcte2PZ5C4ZCe7XcdLCMtqoNvV+B5Rgi
	 4XTYL1JgCx4fUBqcbY6azjh5xqZo9EqMMrirg9uE7yOk0L2CvABYIVm2aB/UEElpkOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586919;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gaaaETBrYBQf6h/u3wYE6JtXkmJQzmDDJ7ebanWtR2U=;
	b=TS4JfOUbhFWh7fKsYb70TtLyan0V63phw1a4ghLd2snGHBvsixFncHKTkbSRvUczaiVw
	 wdViFUXq8QRzPIw7YHaArs5YNjtZjdZflJeq5fB0rs2aQwlqzlbW+lRoTG817ESflFykN
	 nGWRNZTJRfLbg1Ii02vHC6GALcHJpoe85BdE4elqebLzL8amJI5ypSkH3PjcgJK1WwpxT
	 BC6SpTj/oSiiQjHAmqQ8lwHo2+Qxe3Jr6gE4DmJEzqpBoVc9qKCWFu492zmyhphccQJOF
	 m3zXHT/dV61aKH+qDCRZEAU1u0HJFZIGN6M2qxnea93Cr55TtSwxvMJmRM+IhajD1og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQpznB5s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1563D606A31F;
	Tue, 29 Dec 2026 23:28:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kQpznB5s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6D5C61F000D9;
	Tue, 29 Dec 2026 23:28:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798586918;
	bh=gaaaETBrYBQf6h/u3wYE6JtXkmJQzmDDJ7ebanWtR2U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=kQpznB5saCDbGS/K7qKKWaCzk3vfdIKV6qK8stUj1WnhkV4ioB21u8bj4WP6hIkEZ
	 0NeqjRk4mn3ysAOCYt0Mnk2+Rwl6deggr9mKZAsHzXvI7YgRqeDm3V9Xe2IxfCpHX6
	 KtARuqOrmw7ByubsDNhAcW7YFWbb0FPbn1Uav6gd4DSMn7Ek5GTERs8QUT3P8JVJTo
	 ytahpNiUcLq+U+719EAYJ6DKmqmlmdtZ4K3FpUqZqs3MhzDHvwShle5Q8hrIkH7SeM
	 syQ/5IW45/69bIzyH2n3Ev414nHHLIpCwTUGX+ui/CS3fBMunUuLHV32sGQ106Zfr7
	 y69GAG5L1cnzQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Wed, 30 Dec 2026 00:28:10 +0100
Subject: [PATCH net 02/11] mptcp: fix MSG_PEEK after a partly peeked skb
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
Message-Id: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-2-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Florian Westphal <fw@strlen.de>, Tao Cui <cuitao@kylinos.cn>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2142; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=qOTO9NKWd8aQmVQp04nk/G682V0lOMS8w3fs8v/z/bQ=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLJNnEQKH9yIWzSDb/2+iY3nr3XuUL7Js/N0MZvMQqELx
 lW/nlwt7ChlYRDjYpAVU2SRbovMn/m8irfEy88CZg4rE8gQBi5OAZiIUicjQ/Oqujr27RPbYmQV
 mOdUOE96UGK59OE+i9s+l864cQYc+s/wPyjVQT/m1avYas5HkjKLd5Zx7r56LX9azIl50bxhfCv
 Z2AA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

When recvmsg() with MSG_PEEK needs another pass, e.g. after having moved
the data from the backlog, the data already peeked is skipped. If this
data ends in the middle of an skb, e.g. the last one peeked, extended
since then by coalescing, the following skbs were skipped too, entirely
or partly, because the length of the data skipped in the first skb was
not counted: the peeked data was then corrupted.

This issue was likely causing a subtest from mptcp_connect_sendfile.sh
to fail, e.g. on NIPA, with a debug kernel. In the "saveWithPeek" mode,
the client saves the data peeked before reading it: the received file
had the same size, but not the same content.

  # 46 ns1 MPTCP -> ns1 (10.0.1.1:10043      ) TCP       (duration   264ms) [FAIL] file received by client does not match (in, out):

The root cause has been confirmed with a debug patch holding the MPTCP
socket lock for 200ms after the first MSG_PEEK pass in recvmsg(): 1000
bytes are peeked, then 1000 bytes are received and coalesced with them,
and 60000 more bytes in other skbs. Without this patch, only 60000 bytes
were peeked instead of 62000, and they were different from the data read
after:

  peek repro: peeked 60000 bytes, DIFFERENT data

To fix this, count the data skipped in the first skb, so that the next
ones are not skipped.

Fixes: 8e04ce45a8db ("mptcp: fix MSG_PEEK stream corruption")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Note: a peek racing with another reader consuming the same data is still
not handled, as before: TCP reports it as an application bug.
---
 net/mptcp/protocol.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 5a138c81654e..47860d6ac74d 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2249,6 +2249,7 @@ static int __mptcp_recvmsg_mskq(struct sock *sk, struct msghdr *msg,
 			delta = copied_total - total_data_len;
 			offset += delta;
 			data_len -= delta;
+			total_data_len += delta;
 		}
 
 		count = min_t(size_t, len - copied, data_len);

-- 
2.55.0

