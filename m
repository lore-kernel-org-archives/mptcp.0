Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798407413;
	b=dulIZU1FvzJgAosWrdIsG8k3GuPJ2VEdE8xXMZ7AsgbtAMNylPgwrOgWIdbvY4CuCzhP
	 VS9wlEgu71qYoPGqroO19lLpmEz9OoNcgwyiKxyUQUEKHnpoj5rKpNGfSdVTsGzbYteWk
	 8RqXizj3YymAAR1ZSOCxmq0aI4pD6wEdGR7GJLx6OFG69CtYPOEb+UrRwq3fTXqyJpzTZ
	 +AJ8djtoZURIH45xFlfk1OC9Pi0gz6E/MGTiFlqG/6taCo+6QDjsOxY16tZAN0G39vRm7
	 VwQoTUOK1H7Exfq+A6vpvBBP+nvLH5e7fZd3SKPwXFv7Q5aFeYhWf5UoqQnpFOl8rxw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798407413;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=eGwmRdGwOKqIwiya4vnmPE79GUavuxMV036mcC5dJfc=;
	b=t2pDWSe1wpwjyYBYtDsBY0Q3ZoEzuv2ybtBLcJfgcH4J2gjV+zgHQeuW5rAOvYYmWVfs
	 DR/N8YWAZEGidqp7KnyQ3Qa7gr6zTpBmgOOCCTs6BwQMGnVam6vElFCiq0wYzkrZs0FO5
	 R+faWiADj62cE0j3+bx3M8L8XJZ0TsL83GrbeEQgsfdR0YBKapZc3p64PXHJovbcjRmyc
	 80ZMyRC/nps+8sWOUQTt4nBPd6HAwU3pR5zf0Ki4a45aYCp5LxpLlq28efVnHsGdYXFEp
	 +4CnTj+7InKEhMwhY6Kae8RhM/uN2U6OPG3MIiQCA2Hu/H/iSzmF0CK5SU5FjlE3KWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=iOVCIBug;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E6AA606A31F
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 21:36:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E6AA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=iOVCIBug
ARC-Seal: i=1; a=rsa-sha256; t=1798407401; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=ewtrCXnK6wqeMQI58K4RShtlgNH3F0sOWl4DhTUVWdp2I6/hDqiQY/5hUmPhu1e8axOl5mLi2J8A2VPCW/rF3w5SSLVmYbTe2EBruoiWTUAf5UuxMwQvsfDkqk8JbFrrrabTFU/W7np0W05/nVdya+T9uDXCVZt+nc9hQlFbEEc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798407401; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=eGwmRdGwOKqIwiya4vnmPE79GUavuxMV036mcC5dJfc=; 
	b=JGxq3BTjcicZOySutG9YBs8gq+0ptOJejiiFjgRHiaO5BvG2EgGN5p88va9q6zjZO/oYmAQDxabuMXKNKNWi6l0bs0/TY7YRvQ19yVT3foIaBPveIZjemnSQBGFenVFVc1FZr9psPiDIXKYXdAe6l6+JBL9AZGBos6BBVlh27LA=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=iOVCIBugwSof3jjzxVaqhZznYpsf/rw/ukZ+JntwWEKPBsSSwfm3padbBbH7uG+KCamCenTT4Ylg8fzCnt0BoHx8gG8vuobrn1D4tNCQI15mcyd+w+z8O23g598r8fBJnuGSf2+s6QpzFQRrqymmLC32e1/7xkPfmEvtJdWHw98=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=eGwmRdGwOKqIwiya4vnmPE79GUavuxMV036mcC5dJfc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798407401164936.2802793774691;
	Sun, 27 Dec 2026 22:36:41 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: matttbe@kernel.org,
	martineau@kernel.org,
	geliang@kernel.org
Cc: fw@strlen.de,
	mptcp@lists.linux.dev,
	stable@vger.kernel.org
Subject: [PATCH mptcp-net] mptcp: diag: fix listeners missing from the dump
Date: Sun, 27 Dec 2026 21:36:40 +0000
Message-ID: <20261227213640.1851610-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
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
X-ZohoMailClient: External

"ss -Ml" does not show all MPTCP listeners when several of them share a
bucket of the listening hash, for example with SO_REUSEPORT. With N
listeners on the same address and port:

  opened: 1 2 3 8 16
  shown:  1 2 2 4 6

mptcp_diag_dump_listeners() stores the position to continue from in
diag_ctx->l_num and compares it with num, the position of the current
socket in the bucket. After each socket that was dumped it also sets num
back to 0, so num is behind the real position and the following sockets
look as if they had been dumped already.

Do not reset num. It is set to 0 at the start of each bucket.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Mythos 5.2 subagents.

To reproduce, as any user and on an unmodified kernel:

  import socket, subprocess
  keep = []
  for i in range(16):
      s = socket.socket(socket.AF_INET, socket.SOCK_STREAM, 262)
      s.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEPORT, 1)
      s.bind(('127.0.0.1', 45123)); s.listen(8); keep.append(s)
  subprocess.run('ss -HMln | grep -c :45123', shell=True)

This prints 6 without this change and 16 with it.

Tested in QEMU: with 16, 100 and 600 listeners the dump shows 6, 14 and 47
of them without this change, and each of them once with it, also with a
4096-byte receive buffer. The diag.sh selftest passes with and without this
change, as it has no test for this case. It needed longer timeouts because
the emulated machine is slow.

Fixes: 4fa39b701ce9 ("mptcp: listen diag dump support")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
 net/mptcp/mptcp_diag.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/mptcp/mptcp_diag.c b/net/mptcp/mptcp_diag.c
index 62d8f1fa7a40..8382f0c61f80 100644
--- a/net/mptcp/mptcp_diag.c
+++ b/net/mptcp/mptcp_diag.c
@@ -131,7 +131,6 @@ static void mptcp_diag_dump_listeners(struct sk_buff *skb, struct netlink_callba
 				return;
 			}
 			diag_ctx->l_num = num + 1;
-			num = 0;
 next_listen:
 			++num;
 		}

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.47.3

