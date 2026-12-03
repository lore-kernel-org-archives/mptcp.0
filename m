Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309577;
	b=OSqqHWHr2VAOYzZ6OYZkrbkiR/4ivWPmSXZpLaenk7xtBs5oJhdBRh8BJ6cCYWWQOvs7
	 aSCLTn9rikY169y7k5kOvnBO7Bqz/D0pePWTZqusauItAtw4az5mPa7ej0aBcxP9LuF50
	 vW8YWisJq0/XBoKUFOq5d5TR0y+3S0rY13w+JqlTKA48Oc8M4A3TbLUryw42azYTWnsES
	 Y8IIdiNt6Q5REL+AliVbbEK44scfTTK3tJ5xqnnadj/baNWyfcRIOMeo/mQaTuy29n+p6
	 KhQ9UIhnZVZ3L6ObL/KnIRCYoglXEEK+cR31l/tOWrbrgLcXFlbijvueCbdrtZ9Jb0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309577;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uwSsXkoLvTQRjduSDIJMN1q6L4vb6q3pz7MFMQeT7jU=;
	b=EYRTbVuEsu11uL+LwwM0Wm56LgGQGBSP+NP8gsLLIA2FJSHRM1oF+B+XXqY2X+4BhDpB
	 WPhzzRLhKL/fMsw2By/YlinqG0hGWqStt3FBFak3d0Yk1JV0UudPXg+nF8wYln3ScXfmZ
	 dxmdMerQCiKmbLyv3E55qfcCrF4+NskpZpOWph+Y2sAV5yNi8iDZCURbVKlwATkck+/kv
	 aGVjX2k65XQP16shVrFHVYLXM7yvycp//KaRFwpYcj1t+f0PIRTuj9Fe8bbY6coTY5Tuf
	 ADFIwOZOc1g2qMcPydyzu3URr4CHLI41GoAFg6OYH+70WVOpXs5wMDrBFAoF0BKJYtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mv7/59B8";
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC2F606A322
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 14:52:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CC2F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mv7/59B8
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f0414c1062so87244695ad.2
        for <mptcp@lists.linux.dev>; Thu, 03 Dec 2026 06:52:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796309576; x=1796914376; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uwSsXkoLvTQRjduSDIJMN1q6L4vb6q3pz7MFMQeT7jU=;
        b=Mv7/59B849kL+9EdOhdYKM77TAe9zkZAPv5yusvfZPobMZNoBi6H1Tm8+a02Mvpiek
         WOqEhm9a3FO7Mv5sfCjMLN9ebH99XbWsBSH6pCmtxhy17YpucEfy1Z24rN9E/sMcTEuX
         0UzGgASOAH671hG5dSY+WuwyR+f5BOI+SU7X8RFnOIAIDkjmrdep139b2e3aaq78NPH5
         xhbusRnRBwxN8pw+Ue/J1NqK/xovpDz+eJXnrzR7LuFKoh3TyaEthq8lHxHUgOO6dL2D
         CWfKu/zWWWT41/TzQL/nwZe7lfDJzTV3CNI38YOrYl3IAFRHa1Alc5lLXx7UYiS+KBwB
         sONA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796309576; x=1796914376;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=uwSsXkoLvTQRjduSDIJMN1q6L4vb6q3pz7MFMQeT7jU=;
        b=BE7+zSi+fLTsUpEICMugOV+0hLOcLh5JdFwDIEPK5dbFDMPSCZ/h4/l7hI5CyjDIy6
         qsN09zyZyNRU99MBDfe4c8A2zou5HagnCTbJ5s8lCoVvqX7FjDiPsZH66SQ6zjl0xcPd
         eBlDazqOWPnvjCJqLcNaazKmKVE0DqOF9C/DISjTqJbe6vUNKkK8Xeg8lxCK/jbnbUGh
         U8MiP8m5kd/3G0XNy1X+Lly7WQwuG/W+XOeYLJBo1O8Cccgy/atcKzTkU5zRH0cO3Tir
         L2ePwf2a98wkriaRhysByt4TJlCau9w93g45enbLMihbcQjfjqlv6/rk/HeNe89MYw8P
         /Piw==
X-Gm-Message-State: APuU4Z8fkh5ksaGt42fYbXORVOlLkrTv2brLmnfpCtgOS5T25F9wpGtm
	38vg94Ru2teLt66E2JSGIYlD4C8TMlD1kaxPovIJVHzshscik5r3/uZ9xf/38Q==
X-Gm-Gg: AZFdTZfQFnO1DAaMtU3/XNngiyuV6kQjndXw6FZ+wUv++7QxzITG8piN/OEwMfDtt8o
	HNpzKoXTLPrQ8V8njaiD1zamO4myfVa7E6rlF4vh2ZG97XPuws4ugQV+75ueSO8mLe4di/3uLks
	aaA8rNgSmwaPk2ZXIPBag9w57Yl6xWK0cmQGP/lEBx5CEjZzf3aHmC8BV61fJEXwGS8cpm0OspW
	Vti3/teWwPMvRLjB0lm1c9RZxS6ZxfnbbgHpG5wXJ1CA78cDz6RpeKw2PE/Uy1ldGUzKKgRodDV
	t0m1TZrR8pIlG9fdCPtoegNX2NSPvgAVey94Y7LFOhh5byw/44tlzpqnTOielAXMvqaoV6aYRU/
	lpo/jZECasNKsIkPOBnAh64iYc7uwyj5UofBfBSZFzhEhQpQ6Es6tcWBZYEe6tZgnVK9mqT9mGY
	kLZv3+duPg7yGY9vReEKzaavC/kSaXWCXIY2l82yeSYXUgkGZLPILoQ5pHriqOzqU9yEQ/5wx9v
	K4dOTcpMGJcY9kKXGty/s91nk7udiFGRIdkIQWtfn4bJbf2wdrkEoo0PxySmU7FoGGs70CEanBu
	reqOOPGX2glvNlQxIg+Ed30JgBQ7sfOcxPnsidDTJgPcmtDD32/xWjvz55qlumPsj75PM1Sa5+i
	l+vcRPbAopCCnH8ez28VKH3xrLZnzEIqf5jiXbvxt
X-Received: by 2002:a17:902:db08:b0:2f0:3e48:8cdd with SMTP id d9443c01a7336-2f03f16acc0mr451584265ad.46.1796309576422;
        Thu, 03 Dec 2026 06:52:56 -0800 (PST)
Received: from zibuyu-fedora ([38.255.17.51])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0ff28fda8sm121226625ad.56.2026.12.03.06.52.55
        for <mptcp@lists.linux.dev>
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:52:56 -0800 (PST)
From: Ruilin Mao <zibuyu423@gmail.com>
To: mptcp@lists.linux.dev
Subject: [PATCH mptcp-next 1/2] selftests/net: use the fixture protocol in the late bind test
Date: Thu,  3 Dec 2026 22:52:41 +0800
Message-ID: <179630953224.20.9618691930737532790.mptcp-525-0001@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179630953224.20.3586549954582163150.mptcp-525-0000@gmail.com>
References: <179630953224.20.3586549954582163150.mptcp-525-0000@gmail.com>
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

The late bind test passes protocol zero to socket(), so its MPTCP and
SCTP variants actually exercise TCP. Use the fixture's protocol, as
the other tests do. This covers delayed port allocation on MPTCP and
makes the documented SCTP expected failures observable.

Fixes: ae5439658cce ("selftests/net: Cover the IP_LOCAL_PORT_RANGE socket option")
Link: https://github.com/multipath-tcp/mptcp_net-next/issues/525
Signed-off-by: Ruilin Mao <zibuyu423@gmail.com>
---
 tools/testing/selftests/net/ip_local_port_range.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/testing/selftests/net/ip_local_port_range.c b/tools/testing/selftests/net/ip_local_port_range.c
index 3d32b33cba46..773aef4cc269 100644
--- a/tools/testing/selftests/net/ip_local_port_range.c
+++ b/tools/testing/selftests/net/ip_local_port_range.c
@@ -415,7 +415,7 @@ TEST_F(ip_local_port_range, late_bind)
 	__u32 range;
 	__u16 port;
 
-	fd = socket(variant->so_domain, variant->so_type, 0);
+	fd = socket(variant->so_domain, variant->so_type, variant->so_protocol);
 	ASSERT_GE(fd, 0) TH_LOG("socket failed");
 
 	range = pack_port_range(40100, 40199);
