Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420707;
	b=g2FREGQt2ajyq4bAhjrNUJkqUW8FXjwUtXUS3IP1IOkuabds0p/SG2cc5QI3+t8cgSJP
	 R8T4ztJaPSj4EKCkW/UXkImJt84GBjrXobNwq+Pj8lXRhV61e3azlV09F6xgeVqljitO0
	 NXCxBTC5YYAgRFWhdruHr9ESJyQ8y4cND2kOv1ZX7Qd5HYI6DZOCQq5VZ84+AFRBmt8wU
	 oujL3XR380pfsjUp/4aAZUMDI9pChiF3gVqeAmnmcKakgdeEdWyEkuEf9jHzr+gCICNz6
	 ROltNNSclpW2PEgzCMUo1ujwpZkhpxx/A4uLWgNAw6P3hYUKv8/t4BYHoqE2USvItSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420707;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=LO8aFfHpSaZGER4IpP8jRqJSNlSglIG0r0cyjYz56DA=;
	b=TOHZir3RSesA2EpB+BWb98ncR1otXGaLd4Urs5eSRIfsbeP2ktkl4DP90mKAo7nBxE3r
	 GSPU9pchzkmwTCcAaFCRI0gOz2HZ+qmn9uwIQO5U36MjdkmjEVAgvb2cG/TwtuNSpzcIs
	 R4wAJcvANbULCYQivGFafi+gL10xiJvGD8TEVXKMMZZD9kX3SHYtVEpFnaOX8TVmiHy1r
	 09Ge2xvHd0lwbU1xEgHSf6h5XB7JsLHToEKXcVVy/a+zcEHM/BIo7JyijpG+v2kSKcJd7
	 wqeAY5q59qy9F0UOXhCLP6urdBdw/zMZSHfHWyy110ZPoH6fpp3/Si9tsbkKat4qs4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+6LqMNl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEA31606A32D;
	Fri,  4 Dec 2026 21:45:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G+6LqMNl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C68E51F0093B;
	Fri,  4 Dec 2026 21:45:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420707;
	bh=LO8aFfHpSaZGER4IpP8jRqJSNlSglIG0r0cyjYz56DA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=G+6LqMNlMu3ukEIpLb5lIsgczjKnwlBMv8ovGJun2JJpdct+UNoALmvCpB9rj3sVk
	 jTkV5nzxnMKygZNfMmHp77Gxf8wzcIGazkJMgFw4jHGXIBki9BzwRmdNvdOfDDE40Z
	 H1n5kvZWLOuE6Dju1e82svG1TG1R8q74/cxCi8/YepkAjro6iP51H94KcuuIU5DTNy
	 EDXd8hCGJ1zfAQNxjWfzLC7BlESBHUC5qPth9mRIR7mX9E6E7pW1AQ6Kx6z14e2iE4
	 tpD9M4bsYqsZsGFjn+pOmSnpfcVw/dtqupLDodNR0EpQ3i5OLNEh7kEykBOLnDwBXW
	 eBPdpQ7Ha6nQg==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 04 Dec 2026 22:44:35 +0100
Subject: [PATCH net-next 03/10] mptcp: pm: don't drop an RM_ADDR because of
 an ADD_ADDR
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
Message-Id: <20261204-net-next-mptcp-misc-feat-7-5-v1-3-1449de51adae@kernel.org>
References: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
In-Reply-To: <20261204-net-next-mptcp-misc-feat-7-5-v1-0-1449de51adae@kernel.org>
To: Mat Martineau <martineau@kernel.org>, Geliang Tang <geliang@kernel.org>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Yonglong Li <liyonglong@chinatelecom.cn>, Shuah Khan <shuah@kernel.org>, 
 Florian Westphal <fw@strlen.de>
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, 
 linux-kselftest@vger.kernel.org, 
 "Matthieu Baerts (NGI0)" <matttbe@kernel.org>, 
 Josef Bacik <josef@toxicpanda.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2580; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=9WnwUEuQOzYpSovafhvBmaCHNO9qs45SpAaeo9qycWo=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKFTQJ3aXtMqzrw6ufzh0lRF3taPEXN/ytutxDyCme9p
 mzVv+hLRykLgxgXg6yYIot0W2T+zOdVvCVefhYwc1iZQIYwcHEKwEROLGD4H5cd/fdqyI5dhev/
 9xgXbS2Y3bv3RNq5+boO16RWhpiG9jL8z+4N5NF43fnh5K37HyYsm59ySrFmocI+9Q//d1huLzr
 9nRkA
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

From: Josef Bacik <josef@toxicpanda.com>

mptcp_pm_remove_addr() gives up, and counts RmAddrTxDrop, if any bit of
pm.addr_signal is set. That dates from the time when the byte was
cleared as a whole after a signal had been sent. Since
commit 119c022096f5 ("mptcp: fix ADD_ADDR and RM_ADDR maybe flush
addr_signal each other") an ADD_ADDR, an echo and an RM_ADDR each clear
their own bit, and they have storage of their own: pm.local, pm.remote
and pm.rm_list_tx. mptcp_pm_announce_addr() looks at its own bit only.

The callers have updated their state by then and ignore the result: the
endpoint is gone, the announcement is forgotten, and the peer never
learns that the address is not valid any more.

When the bit of an echo is set at the arrival of the peer's ADD_ADDR,
it stays set until the PM worker has sent the ACK. An endpoint that is
removed in between loses its RM_ADDR.

Only a pending RM_ADDR stands in the way, as rm_list_tx would be
overwritten. The ACK that is sent at once carries the ADD_ADDR or the
echo then, and the RM_ADDR goes with a later packet. That is fine: an
ADD_ADDR, an echo and an RM_ADDR should rarely have to be sent at the
same time.

This issue has been found with the help of an LLM. It has not been
reproduced: the endpoint has to be removed before the PM worker sends
the pending ADD_ADDR or echo, a window that a Packetdrill script cannot
target. This fix is based on code inspection only, which is acceptable
here: the issue is clear from the code, and the fix is a one-liner.

Fixes: 119c022096f5 ("mptcp: fix ADD_ADDR and RM_ADDR maybe flush addr_signal each other")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
[ Use mptcp_pm_should_rm_signal() instead of a comment. Fixes tag:
  119c022096f5 instead of 42842a425ad6. Commit message: remove the
  number of attempts, say which packet carries the RM_ADDR then, and
  when the echo bit is set + how the issue was found, and why it is fine
  without a reproducer. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
 net/mptcp/pm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/pm.c b/net/mptcp/pm.c
index dacd3cf358f5..f12a8bfbb2a9 100644
--- a/net/mptcp/pm.c
+++ b/net/mptcp/pm.c
@@ -529,7 +529,7 @@ int mptcp_pm_remove_addr(struct mptcp_sock *msk, const struct mptcp_rm_list *rm_
 
 	pr_debug("msk=%p, rm_list_nr=%d\n", msk, rm_list->nr);
 
-	if (rm_addr) {
+	if (mptcp_pm_should_rm_signal(msk)) {
 		MPTCP_ADD_STATS(sock_net((struct sock *)msk),
 				MPTCP_MIB_RMADDRTXDROP, rm_list->nr);
 		return -EINVAL;

-- 
2.55.0

