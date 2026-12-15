Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353285;
	b=esEXUYXPNR7IQx07yupB01gFbQjBX4SeSMulL2Uv7P5tONMx8QbHGp7+3WeUSWKD6fsz
	 AaLKhvm/HD+PIdbCMATMb0nldH1X51gMDNyVsLxq7XqorjBi8l5jYpfIABfidV5NkWNGb
	 NFD9upV8V+pZoqxFsAZvj8TUlpAlKkh8xNRilsnkDgbGWQKw1tNrQiOEDFay1GaZpuvmZ
	 6P58uOyU+f4/jm7SURauFlIwnwjRg2Tm2JacO5ntrSnIXX78SMQauCtTP++5isbc+5sQ3
	 fkMHz3uQl7gx1fpkTeG3bAcDLG4PbNtXxrTg2r0uYF7sj3vO2IVm8IbJBThBWzOHjGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353285;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gKq3KOfg3c6etnfrukbdQlAH7Q/vMV9F3ZkGskUZw04=;
	b=EKzsrNLC5Lx/N+dm2mbe9QS4jWH92vGIsWbkXIa+68tXcva8EXTmyehIiMbWj1ncu1jW
	 dGFuD3kj1XQaIYDGTn/y7KbSDjnWJ/kBlKkIH5N1JAv7U71qhdMhHBnIR/+f2NZn/REqh
	 or16msg6QFH4kRKYQvQwytOv70n11crAJn7p9OE5E99yn23ay5/phj50CLjk9HlrkCC2r
	 +/yO/kgg22IOFSpfdj7mlhET5gy9cbyBbEZYy8WQsO86SBzbX5lXTk3YO3j+FOPnjikP5
	 rqIFfF211e/uxUizmFuvZDNrPUwwLyGgQHjETIhzai5LYovH4muoszH4ciMY8kqLr2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzRqUJkk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596C7606A31D;
	Tue, 15 Dec 2026 16:48:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lzRqUJkk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 784ED1F00936;
	Tue, 15 Dec 2026 16:48:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797353285;
	bh=gKq3KOfg3c6etnfrukbdQlAH7Q/vMV9F3ZkGskUZw04=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=lzRqUJkkEDkqtP2ClniK4H9fqVYjLbIEpO6XgXQZSncYo2XFfYrHs0+WpAN71Kq2k
	 05eWQ8fHEBGVGQLhXLT8D49uat//qjxFqT/3U4PiE+GoI/qsM6M40OPE4mwqXGX3QC
	 WprfQcbroVVZQS5CIctUg54ZirHiCw0lcIEPhqXjl3c8KzqXlqMXbY47h3BsCootRN
	 H4/SXWH3CN/kyPwa1d9k6p50eD3/fNtnMhG4ZblGdI609n2cyWXT3RN4rA/7JVkobH
	 /tbUHC1g10H2NLDH/PHiquTwhJv2yiuVTxHNTv7Nbi3AjG4bzC3E+9FKzjR8U/0a0e
	 5f9ti1wyEA3gQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Tue, 15 Dec 2026 17:47:13 +0100
Subject: [PATCH net 8/9] mptcp: pm: kernel: count endpoint listeners as
 sockets in use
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
Message-Id: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-8-39063154cdfb@kernel.org>
References: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
In-Reply-To: <20261215-net-mptcp-misc-fixes-7-5-rc0-v1-0-39063154cdfb@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Davide Caratti <dcaratti@redhat.com>, Christoph Paasch <cpaasch@openai.com>, 
 Florian Westphal <fw@strlen.de>, Dmytro Shytyi <dmytro@shytyi.net>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, stable@vger.kernel.org, 
 Kyuwon Cho <kyuwoncho18@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3842; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=8VHMBSdA6HxdlYONk4Avf44KwRYKD0UN/4c6tieuWVE=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLIV8zU1Txhn/li4xDJF+n7eo6PqyR/r179lFGLovcVus
 W1VjWlPRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwESkHjH8zylf8nWW6drZBit5
 6/NO7jTZ9PD5ypSapTcFGarcT6rLyzH84TjFWa115xI/r0TSHtMNLJ97Sp4/qkpzstVssTAIKA/
 gBgA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The listener that the in-kernel path manager creates for a "signal"
endpoint with a port is not counted in the "sockets" column of the MPTCP
or MPTCPv6 row of /proc/net/protocols, but it is uncounted when it is
closed. Each removal of such an endpoint then hides one MPTCP socket of
the same family from this column, for the lifetime of the netns.

mptcp_check_listen_stop() decrements this counter for any MPTCP socket
closed in TCP_LISTEN state, and mptcp_listen() increments it when
listen() succeeds. But mptcp_pm_nl_create_listen_socket() sets its MPTCP
socket in TCP_LISTEN state without incrementing it. This socket is
closed when the endpoint is deleted or flushed, when adding the endpoint
fails after the creation of the listener, e.g. because its ID is already
used, and when the netns is dismantled.

Nothing depends on this counter, it is only displayed. But it is wrong
once such an endpoint has been added: its listener is not counted while
"ss -Ml" lists it, and after its removal, the total is one below the
number of MPTCP sockets of the same family in use, a negative total
being displayed as 0 by sock_prot_inuse_get().

The counter was introduced by commit c558246ee73e ("mptcp: add
statistics for mptcp socket in use"), when only the subflow of this
socket was in TCP_LISTEN state. Commit 57fc0f1ceaa4 ("mptcp: ensure
listener is unhashed before updating the sk status") then set this
socket in TCP_LISTEN state too, without counting it.

The fix used here is to increment the counter when __inet_listen_sk()
succeeds, as mptcp_listen() does. If it fails, the subflow is back in
TCP_CLOSE: move this socket back to this state too, also as
mptcp_listen() does. It was left in TCP_LISTEN, which triggered a
warning when it was released, e.g. after a socket in TCP repair mode
had been bound to the same address and port in between, as reported by
Sashiko:

  WARNING: net/mptcp/protocol.c:3542 at mptcp_check_listen_stop.part.0+0x4f/0xb0, CPU#0: ip/2816
  Call Trace:
   __mptcp_close+0x2bf/0x310
   mptcp_close+0x23/0x80
   inet_release+0x43/0x80
   sock_release+0x24/0x70
   mptcp_pm_nl_add_addr_doit+0x266/0x3b0

This issue has been found by an AI code review agent, while reviewing
the code of commit 724ee40d2dda ("mptcp: pm: don't let listeners pin
their netns"), and confirmed with a new Packetdrill test, and with a
shell script adding and flushing such an endpoint 3 times in a new
netns, then creating 3 MPTCP listeners. Without this patch:

  kernel_listener_inuse.pkt:15: error executing `test $(awk '/^MPTCP/ { n += $3 } END { print n }' /proc/net/protocols) -eq 2` command: non-zero status 1

  inuse: endpoint 1 present: 0 (expected 1)
  [...]
  inuse: 3 user listeners: 0 (expected 3)

Fixes: 57fc0f1ceaa4 ("mptcp: ensure listener is unhashed before updating the sk status")
Cc: stable@vger.kernel.org
Reported-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Closes: https://lore.kernel.org/mptcp/179502042942.2742790.17887994424282536144@gmail.com
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/pm_kernel.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index d465524902f0..725b2b073e35 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -915,7 +915,14 @@ static int mptcp_pm_nl_create_listen_socket(struct sock *sk,
 	if (!err)
 		mptcp_event_pm_listener(ssk, MPTCP_EVENT_LISTENER_CREATED);
 	release_sock(ssk);
-	return err;
+	if (err) {
+		/* the subflow is back in TCP_CLOSE: like in mptcp_listen() */
+		inet_sk_state_store(newsk, TCP_CLOSE);
+		return err;
+	}
+
+	sock_prot_inuse_add(sock_net(newsk), newsk->sk_prot, 1);
+	return 0;
 }
 
 int mptcp_pm_nl_get_local_id(struct mptcp_sock *msk,

-- 
2.55.0

