Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798585499;
	b=ExoR7tGua4b322B5OSdYqbk/JlPwVh18jzzNwNPA+V0/LgVYVwbsT46li/XN4+MvgUWg
	 1TLgl/MD/RHAX3TeLGuYZBInP6RdMqhP5trkemL508ccUYFN6HQTTk1mgxmkqspBk6wZd
	 FTcfMdnmn/oqepvBGMVuQP3TTmLRbSRX7ftOGSph0h0BJVhDYhSvja5vQLHUDY2EbNVIF
	 KtimhyTVPN7TPsI+7F8R5zz2ky/613tG0OxK+iXSPXmjbYtdAjszcitq2xctGuqzjbG4Y
	 XsuewfTlFQcWxkotOrhGM0br/daXfKH/q8us6MxYdgrEE/HICoZtjnNSsalAkbkAMuw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798585499;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-ZohoMailClient;
	bh=b2Zhc9J0pXSpAGxQ/yOao1bK3opQQPQi366hjE2oqos=;
	b=xVRM21wXrNxXWhMkV9xm4bExm0ym10meD6NoCW2w+sLh4iHudneceosl650/2qbTEGYN
	 njKRRxWj0rX0LQId6mQAVnsyRqoRsLievxx4vGmXMmYnw81QuHxKLvOoH3f3caOESv4+g
	 WkrKbk2ghbm0IfzHjReXpOvAFwSJM14GFD+rIktiPxVpkPv2fjnH6xDS2yRSQwmZcB8Pv
	 FI52BZlj3OqetKuUk2jfzir3zrh+iYCzwDqcIgx4pql1Tp5QDTMZTeAYEzJyfdbRBRlSJ
	 90FIDIC4ZHXSKPtkpbfxQGart+sFhhnGqqxzgJA5/o7kRTM/rOhoBpfiHxkPJPfQlYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=LrBaLwmR;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
Received: from sender-op-o13.zoho.eu (sender-op-o13.zoho.eu [136.143.169.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1743E606A31F
	for <mptcp@lists.linux.dev>; Tue, 29 Dec 2026 23:04:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1743E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=LrBaLwmR
ARC-Seal: i=1; a=rsa-sha256; t=1798585488; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=BE0du1JgsUs4Juz5EV14GYNZDNlDyy7gmsRgwuI0UN78ZVMtmlY+dX0+DcdZf0GRVOUNEyBdnec06d8sEN4qYeQuooOtNfprTk44M5fvkntrRpsud5W1bqM/ogScSaed9xa/tJOIsrv2JZHYd8Sg+dpGBnRlhoRMfb5WZRIJUqk=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798585488; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=b2Zhc9J0pXSpAGxQ/yOao1bK3opQQPQi366hjE2oqos=; 
	b=RPoQzTRznLJqrDbQpRWoGLUN8eLMyYciMKs4wDa7yLSZe6mUQzQ090XI3ovSxGSm/2fkevNBlQ5S8JUtEmJFQjqNh8sZPyYQlv/jOZLNK/DzUiQrEH6LUkun6PwQQhG/cEddk1aRv2NzawDMEbSSafmne2AmGhB+fKjBLAHPy50=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=LrBaLwmR74HiSCNpjv20tpJ3NNLRR2mQVgxpCAfPXVpQ5nkylrl6eCI5DDyta4RYq0MPOTl9sBVijxhs8ud+cEwgrN+bzGsOApXmx4opcBYluLwiknb5VzmjNZDcIME+vq5K1qdrIKX3a31TF16ZnsZ50NAOGos2dYP0WviiKRY=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=b2Zhc9J0pXSpAGxQ/yOao1bK3opQQPQi366hjE2oqos=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798585486709649.2050907387647;
	Wed, 30 Dec 2026 00:04:46 +0100 (CET)
Message-ID: <28d7c0e1-b62c-4aa5-a295-76a79c7cbe46@lucianonery.dev>
Date: Wed, 30 Dec 2026 00:04:45 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH mptcp-net] mptcp: diag: fix listeners missing from the
 dump
To: Matthieu Baerts <matttbe@kernel.org>
Cc: martineau@kernel.org, geliang@kernel.org, fw@strlen.de,
 mptcp@lists.linux.dev, stable@vger.kernel.org
References: <20261227213640.1851610-1-luciano@lucianonery.dev>
 <3114260e-5e02-4e93-a903-609f318344a9@kernel.org>
 <17146e90-3685-4c75-9d24-dbeb039cd7c6@kernel.org>
Content-Language: en-US
From: Luciano Nery <luciano@lucianonery.dev>
In-Reply-To: <17146e90-3685-4c75-9d24-dbeb039cd7c6@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ZohoMailClient: External

hi Matthieu

> I just applied this patch in our tree (fixes for -next) without the
> mentioned line above:

thanks for the review and for applying it, im new to contributing to the
linux kernel so i appreciate it, and removing that line is fine with me

Luciano
