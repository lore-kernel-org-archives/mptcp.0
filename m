Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486002;
	b=HspnhaaAiQDnBkKR9hGpNa9cZ9O0+3Boi+Hwg5zyD7Zmzw/tSzsCDK8prUxBW/khY1Zy
	 kiRiP3i2hE/+WCP4kF/hIOV2jp2f42sMpV1jDPXpw8WeQ1AToNOqETzivQfWm7jFeZtiu
	 Lv4VLiVS40KYPnJGpuzAWPxNwrBmwf5gt1qEB1rtbSIDOFtoq+R69FPdY4S6pwHr8kAqt
	 Wl3i54ZeeZdIzWcKVApofgb22Jkiuw788Wl9JIIBr+CIVg8txQ5vryJmW6bGoXMk7N4o1
	 zWJEsOLeuW8T+D23ncBUl2IaWKF6lAIXvd3DqpzZNqLrihy7F6zyIkc3vFVbgVPO7MQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486002;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=dfuPH5b+lKvKtKmPLhMgTbFagJUwX/CFQjxAbKrzM6w=;
	b=en/mQCDQmdF/+Tv13SRZK4dw3S6J6xPSJynbbK9l0YVvI0I8KjDnMJZh7N3tV6jZBMCc
	 W2Rvn5m0wEILK51B/j0Ye1c24W6kTU6FtZQA8qWpCxylCgDab+vIYnbljDQfIdO3XNPRu
	 ePzH67pen0EHzSuPIcFT8adpTu9/Hya7XAHjX7Qe2h2XXY9V24nlIi1TeZnX4bCpRVtOP
	 INBSAhtGhs54CupZq+KWW/TvIkRKv9XPfLjQ3yQk3D8VSqRvaLGUeMj3ZstwAgkBMiHqN
	 AhUg1ZVDEVZnvafZXk5KcogYbCwg03pmezxEmzgY7iYREiZfgpuN5rroilqX6PibseQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifPZi3ug;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A7BD606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:26:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifPZi3ug
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A6AC81F000DB;
	Mon, 28 Dec 2026 19:26:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798486002;
	bh=dfuPH5b+lKvKtKmPLhMgTbFagJUwX/CFQjxAbKrzM6w=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=ifPZi3ugbCYWHu4yC8ZCTLoAJpC8XSUFnIkvmwHl4Ca3M3vB0rO8ZzxGDPxQDA3N/
	 UAWrge7zA0p6P5Vy3DnRZ1AbfkPtDQRQQQQWQNWeNR5vmlYcvyDvxesfVZAEhEF9FZ
	 zAtie2wdtAcm5nBAxvxzUCgqGEIxYYvbmR3mjfJnhkKQtSHaz7Od5P7SrXLyIIWWHq
	 4XPFdi4hxz4qXoRxwfZ7JEihHzWqN07poswcsgT50MgB1DroP4+UC+wfcPe3XNsb1q
	 1+KsRx99BGIRJXM9hu3rIQhgZJ//Am7kLwMJcjhgQ77A3/86ZgqwXfbaqGmKTDIWGP
	 G+jMUsjIgaJdQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Mon, 28 Dec 2026 20:26:01 +0100
Subject: [PATCH mptcp-net v4 19/19] mptcp: pm: kernel: laminar: set ID 0 if
 needed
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
Message-Id: <20261228-mptcp-cmason-fixes-extract1-v4-19-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2676; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=oST63INnaLDHEYeCfSn9mNQy76qqKJxfaVsDKXvFAds=;
 b=owGbwMvMwCVWo/Th0Gd3rumMp9WSGLKNtt9T3yYkX8BgYmbcVOUrVLtIqd2godHz5C1ur/vvd
 jzX9l/YUcrCIMbFICumyCLdFpk/83kVb4mXnwXMHFYmkCEMXJwCMJEHTQz/w62y/x2yY/mw6t26
 5qMb5Z22fmaz4Tl/WuAK87/qYs5tSYwMD+Ulb1ruP/qDaZ/uk/0KP96kaGfx9Vd4X1jk8OLvtS/
 hTAA=
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

The address used by the initial subflow always has the ID 0, even if it
is linked to an endpoint, with another ID. When this subflow is closed,
and this endpoint has the 'laminar' flag, it can be used again to create
a subflow to an address announced by the other peer. But this was done
with the ID of the endpoint.

The other peer then sees the same address with two different IDs, and
this subflow is not closed when the endpoint is removed, because the ID
0 is used there. Set the ID 0, similar to what is done with the other
types of endpoints.

This issue was found by an AI code review agent (Sashiko), and can be
reproduced: the new subflow has the ID 1, and it stays established after
having removed the endpoint.

Fixes: 539f6b9de39e ("mptcp: pm: in-kernel: add laminar endpoints")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
Changes in v4: simpler: no longer set mpc_endpoint_id if it was not set
    yet, see the first note.
Changes in v3: set mpc_endpoint_id if it was not set yet. (Clashiko)

Note (Clashiko): mpc_endpoint_id might not be set yet, e.g. when the
endpoint has just been added, or when the initial subflow has been
closed before the first ADD_ADDR: the ID of the endpoint is then still
used. This is not new, not specific to the 'laminar' endpoints, and has
a limited impact. It is fixed for all of them by a patch for mptcp-next:
"mptcp: pm: kernel: always use ID 0 for MPC endp".

Note (Clashiko): mpc_endpoint_id was not reset on disconnect either.
This is not new, and fixed by a new patch in this series: "mptcp: pm:
reset MPC endpoint ID on disconnect".

Note (Clashiko): a 'laminar' endpoint with a port cannot be used, and
prevents the use of the next ones. This is not new, and fixed by a patch
for mptcp-next: "mptcp: pm: kernel: laminar: skip endp with a port".

Note (Clashiko): the number of subflows can go over the limit when an
ADD_ADDR is received, whatever the endpoints. This is not new, and fixed
by "mptcp: pm: kernel: respect subflows limit", to be sent later.
---
 net/mptcp/pm_kernel.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mptcp/pm_kernel.c b/net/mptcp/pm_kernel.c
index 4b450f543bde..15c15718e982 100644
--- a/net/mptcp/pm_kernel.c
+++ b/net/mptcp/pm_kernel.c
@@ -575,6 +575,9 @@ fill_local_laminar_endp(struct mptcp_sock *msk, struct mptcp_addr_info *remote,
 		    local->addr.id != msk->mpc_endpoint_id)
 			msk->pm.local_addr_used++;
 
+		/* Special case for ID0: set the correct ID */
+		local->addr.id = mptcp_endp_get_local_id(msk, &local->addr);
+
 		msk->pm.extra_subflows++;
 		found = 1;
 		break;

-- 
2.55.0

