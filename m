Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797616780;
	b=XNAi2AJdWCwE0nIHUdNtM3RQVJkOwfrdcW1q6urDrIqrFURfSeNF9WgPbXm5opbfg/U4
	 Z05i5I5z7uJa3Nag/k+xeQQdPpwGqqQ4e4WcW3qV0pMoGvMRneSnE9LxeUScG7XIQ0xyg
	 GoYUQjeqSg6CAjlFKYWI1P9fJascswPa5KyxnzhXxZ23JSsPdYS4SVOOiGen8U1UhMG+0
	 JvG7zrw6k6LxLIM1mP84y6RcP/8uKAEm0lSa/N0QKSTviaexuiRi3JS2vXAUdlnLOUx51
	 ggxXuGxaikycRYZfWCA327ZXkdT/wr+w6SmP/6uwmpAJP6XYlf7xNTPU3wRkDK6Mbqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797616780;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=HmDtyAHJ/xdhVo+ueS38oZ+7Ojw2kvSqkYWG9E6atHQ=;
	b=FpMHrsZbUmoUJ75WlwctHnXyY+r7HQLQMB6Z9PS2t0tgKUHFIxodQ3ZaMTaNjLF7Gygw
	 jDMuJpfR4gTJg51PUidA780WNpD238DhoFQKkPERuDpQub7VwmGB6M89aqf0VPggS4a91
	 DpkuqJFdOXO3jtyKnncYaFzbtpxtcutfXfksPMZ1j0tgBF4gkJqRY6GL8adbUt5CH9APS
	 AOCrK4+dHYwZ0Jrzixm9dxjmrdz8mnuObP8mZ6WEBI3s7c0kmgPqAE+CEkY/y5TpJZbUY
	 f01XN1dyvMmqq18VOeTz9uiNOA649HcuWuOAAeUJ7zKJKfj/GjgqEikkKDwcmI8/Q0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoL4kCCM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0C9E606A332
	for <mptcp@lists.linux.dev>; Fri, 18 Dec 2026 17:59:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CoL4kCCM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E3DC41F000DE;
	Fri, 18 Dec 2026 17:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797616780;
	bh=HmDtyAHJ/xdhVo+ueS38oZ+7Ojw2kvSqkYWG9E6atHQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CoL4kCCMEzXG/IlvBO1DXj++o/cA4J5t119vyphAHh/Irc8qMTUPfvj9Oxp9m2hCV
	 rH18lE2RTh7/INtJ2Ip5cgOPl9FymOQWto8GBYAgOexcxaBZ6IqdEoKExTb35cvspY
	 b7Kxy1fMoWIT3fWb/As0KE0DRggbMZl9K4KDIhEC0oQjv2XjSVnrjMLCqWufumTjqO
	 8y8JYla2H80UV1AIcPI7YWs6ErfyPfRrfptRc4RXNR8ZU0hLQeXRIPJtJHjz4+KspJ
	 Byoc7xzfev+OynBkb57eBENfUfuCvM9+gCanM3ymETYkJ5QDgYRoYYw9tcusBfXpfy
	 YwhtX7hwxQhSQ==
From: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
Date: Fri, 18 Dec 2026 18:58:16 +0100
Subject: [PATCH mptcp-net v6 03/15] mptcp: pm: userspace: don't dump
 initial ID0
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
Message-Id: <20261218-mptcp-pm-userspace-id0-case-v6-3-97023dab5c3e@kernel.org>
References: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
In-Reply-To: <20261218-mptcp-pm-userspace-id0-case-v6-0-97023dab5c3e@kernel.org>
To: MPTCP Linux <mptcp@lists.linux.dev>
Cc: "Matthieu Baerts (NGI0)" <matttbe@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1701; i=matttbe@kernel.org;
 h=from:subject:message-id; bh=H9h5r23UrgXYVa6gUHJCJit0cSIa1S6yidX3A+B8l6g=;
 b=kA0DAAoWfCLwwvNHCpcByyZiAGsldH+j2nMUUyN+GqMqCLDzXhOZus+9sbmGOg3ECRzXD89dW
 Yh1BAAWCgAdFiEEG4ZZb5nneg10Sk44fCLwwvNHCpcFAmsldH8ACgkQfCLwwvNHCpdMoAD/QCU1
 2k6KHyjsCDE3lICJUvyX9iTI3kXsTMf8oh7LTvMA/3qzcdNpB0DGPFWbUJGkOJ9v0TQ//7hLJ9O
 Ma2o7GjUH
X-Developer-Key: i=matttbe@kernel.org; a=openpgp;
 fpr=E8CB85F76877057A6E27F77AF6B7824F4269A073

With the commit "mptcp: pm: userspace: properly handle the ID0 case",
the initial ID0 address is present in the local addr list when the
connection has been created. Not to change the previous behaviour, but
also to have a similar behaviour than what is done with the in-kernel
PM, the initial ID0 address is not dumped with the rest.

All ID0 entries without a specific port are linked to the initial
address and port: they are not dumped either, even if they have been
(re-)created by the userspace daemon, e.g. with a new subflow using the
ID0, which was dumped before. Such entry can still be retrieved by
asking for the ID 0 explicitly.

Fixes: 34e74a5cf3b7 ("mptcp: implement mptcp_userspace_pm_dump_addr")
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
---
v3:
 - use is_init_id0() helper, to check the port and not the flags
   (prev workaround, but doesn't work if modified later)
v5:
 - Moved after the patch adding the ID0 entry, for the bisection.
 - Clarify which ID0 entries are not dumped, and the "get". (Clashiko)
---
 net/mptcp/pm_userspace.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
index a3711f3a7143..bf7814149fe4 100644
--- a/net/mptcp/pm_userspace.c
+++ b/net/mptcp/pm_userspace.c
@@ -683,7 +683,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
 	lock_sock(sk);
 	spin_lock_bh(&msk->pm.lock);
 	mptcp_for_each_userspace_pm_addr(msk, entry) {
-		if (test_bit(entry->addr.id, bitmap->map))
+		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
 			continue;
 
 		if (mptcp_pm_genl_fill_addr(msg, cb, entry) < 0)

-- 
2.55.0

