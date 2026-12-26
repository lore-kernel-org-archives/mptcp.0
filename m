Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.218.163.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798292289;
	b=mzymEBeVGoXj1i44JA4TNLZmTyB3/z7FvMsGNpOLR2yuD0QZiwAneSfQQrB+8q8JomgL
	 6i1VvzDzVMbL8dXMw65dr6+Yqr/w0rJRwZ3Cy+UWQ2lq6i4gg0OayBVYeYNfswMK4MO+r
	 sWNrmr/RhrrfQymCdwGd61qEagXcILtTUrTbPreQnhgpCdc7gWsWIkSV9u71iJmhn0i5x
	 SH31BKjF0WaXls6jWqtRfnkiMNYLpErxkJaPNWOwCam4GEM8QGmNvi6P8YTHLHPRkd7fh
	 0/gx1Ln6HdrLm2haH3M1Dk/eeghTRisGpgqFrzsXdXQ1U7lrT1MlSuoq1GUfDsc61Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798292289;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Subject:Date:Message-ID:
	 Reply-To:List-Unsubscribe:Content-Type:Content-Transfer-Encoding:
	 MIME-Version;
	bh=FnWjrgMbVtcJ3Q0V0x6nOUacgCJeuT3wUpFJnc1hxdo=;
	b=Vwm2Xf8MVKxfpttMw2zIS6ZHVUYNHExhcIBJaaypkLpYQkDlf4+QKhjq3oj4Yiz1ZfYp
	 Axor4NJu9h8VHNH9K1FOWJaCYIf4eAL1QNDlXkPwladP78MIVAsj/UX+CxBWtM6LM+W6B
	 sl3ZLQbIfs7UHVtZgtXv/m8uL6ASZHa1+LBLmvh/BkuDtuwDIraG3u95pXsnR2AUvir3T
	 Ya41yWCZ2UdUvLpO64ytwTHfWqMaRdEU5THE4BJ1smx0wG/Lr096nQTD44FwftK7Ijvmi
	 0ls5EwKO6MuBffzDrqMWYIqlN58f0niaqpXoeqvQhsvqdUZvCVdbUURy80Dv1oYYosA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mailpal.com;
	spf=pass smtp.mailfrom=mailpal.com;
	dkim=pass header.d=mailpal.com header.i=@mailpal.com header.a=rsa-sha256 header.s=rsa header.b=crETLAGJ;
	arc=none smtp.remote-ip=216.218.163.119
Received: from mail.mailpal.com (mail.mailpal.com [216.218.163.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7273D606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 13:38:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7273D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=mailpal.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mailpal.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=mailpal.com header.i=@mailpal.com header.a=rsa-sha256 header.s=rsa header.b=crETLAGJ
Received: from [198.18.0.1] (unknown [91.243.81.231] (AS199524 G-Core Labs S.A., SG))
	(using TLSv1.3 with cipher TLS13_AES_256_GCM_SHA384)
	by mail.mailpal.com (Stalwart SMTP) with ESMTPSA id 4D4E34D09469668;
	Sat, 26 Dec 2026 13:38:02 +0000
Authentication-Results: mail.mailpal.com; none
DKIM-Signature: v=1; a=rsa-sha256; s=rsa; d=mailpal.com; c=relaxed/relaxed; r=y;
	h=MIME-Version:Content-Transfer-Encoding:Content-Type:List-Unsubscribe
	:Reply-To:Message-ID:Date:Subject:To:From:Cc:In-Reply-To:References
	:List-Id:Organization:User-Agent:Thread-Topic:Thread-Index; t=1798292282;
	x=1799156282; bh=FnWjrgMbVtcJ3Q0V0x6nOUacgCJeuT3wUpFJnc1hxdo=; b=crETLAGJ79
	lTzyEObjARuxj/KLbgqreKy8pLCTV9a2VznebWipL1MIXMtxbw6GYvv4tdtYEjPwF4GQSmHudDU
	CknQ6L//0aahSFmKVKV4ajtY8fc0Yd6x6ugD2fltldWbyWmgp8kgS3CTT5sHfY87W+biGiVKsHh
	lF9XGqYo8lcNN8ZxLViWDq5HNHySEJJXk/wHa8Hgo0XluBRnwEsCN83+Z8nPGAZoWhdTxWGNszW
	MVOs6xTd3aI08Ax5Hwv8QkzSgZLmbSZkcmdlunhQkazdoh065gbGudc2gBzmuVkq361svpS2TvH
	yqbgPuLmDUEuqkZwG6syxLks88GXV+gw==;
From: PR Vibe <id-gmzpj-rmjtm-brknz-vfjks@mailpal.com>
To: mptcp@lists.linux.dev
Subject: PRvibe: press releases from vibe coders, no junk
Date: Sat, 26 Dec 2026 16:37:59 +0300
Message-ID: <179829227959.58648.1812990823269678510@mailpal.com>
Reply-To: id-gmzpj-rmjtm-brknz-vfjks@mailpal.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi =E2=80=94 I'm Anti Danilevsky, the solo founder and vibe coder behind PRvi=
be.

PRvibe is where indie developers publish short press releases about their pro=
ducts. Subscribe by email or RSS for only the news you care about =E2=80=94 e=
very release is AI-moderated, so no junk.

Soon a 10 USD fee per release will be added, so only those who really need to=
 announce something will publish, and quality will rise.

If you never subscribe, you'll never hear from me again =E2=80=94 I value you=
r privacy and I hate spam.

Subscribe: https://prvibe.com/
Feed: https://prvibe.com/launches
RSS: https://api.prvibe.com/api/rss

Thank you for reading.
Anti Danilevsky, PRvibe

P.S. If you never want to hear from me again, reply "stop" and I'll delete yo=
ur address.
